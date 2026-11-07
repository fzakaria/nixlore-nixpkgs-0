From: "Gordon01" <Gordon01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: diffoscope
Date: Sat, 07 Nov 2026 11:25:29 +0000
Message-ID: <554181.c6706213329@nixpkgs.nixlore.dev>
In-Reply-To: <554181@nixpkgs.nixlore.dev>
References: <554181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554181#issuecomment-6706213329
X-GitHub-Login: Gordon01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've encountered the flaky tests again. Below is the report produced by Copilot @ GPT-6.1 Sol.

Looks like it's unrelated to packages and is a kernel/libc bug presumably.

CC: #583783

A mentioned C reproducer
```C
#include <errno.h>
#include <fcntl.h>
#include <signal.h>
#include <stdio.h>
#include <stdlib.h>
#include <sys/mman.h>
#include <sys/stat.h>
#include <sys/wait.h>
#include <unistd.h>

static void writer(const char *path) {
    int fd;
    while ((fd = open(path, O_WRONLY | O_NONBLOCK)) < 0) {
        if (errno != ENXIO) _exit(2);
    }
    if (fcntl(fd, F_SETFL, 0) < 0 || close(fd) < 0) _exit(3);
    _exit(0);
}

int main(void) {
    char directory[] = "/tmp/fifo-reproducer-XXXXXX";
    if (!mkdtemp(directory)) return 2;
    char paths[2][256];
    for (int i = 0; i < 2; ++i) {
        snprintf(paths[i], sizeof(paths[i]), "%s/fifo%d", directory, i + 1);
        if (mkfifo(paths[i], 0600)) return 2;
    }
    volatile int *state = mmap(NULL, 4096, PROT_READ | PROT_WRITE,
                              MAP_SHARED | MAP_ANON, -1, 0);
    if (state == MAP_FAILED) return 2;
    int result = 0;
    for (int attempt = 1; attempt <= 500; ++attempt) {
        *state = 0;
        pid_t children[3];
        for (int i = 0; i < 3; ++i) {
            children[i] = fork();
            if (children[i] < 0) return 2;
            if (children[i] == 0) {
                if (i < 2) writer(paths[i]);
                int a = open(paths[0], O_RDONLY);
                int b = open(paths[1], O_RDONLY);
                if (a < 0 || b < 0) _exit(4);
                char buffer[4096];
                *state = a;
                if (read(a, buffer, sizeof(buffer)) != 0) _exit(5);
                *state = b;
                if (read(b, buffer, sizeof(buffer)) != 0) _exit(6);
                _exit(0);
            }
        }
        int done[3] = {0, 0, 0};
        for (int tick = 0; tick < 200 && !done[2]; ++tick) {
            for (int i = 0; i < 3; ++i) {
                int status;
                if (!done[i] && waitpid(children[i], &status, WNOHANG) == children[i]) {
                    done[i] = 1;
                    if (!WIFEXITED(status) || WEXITSTATUS(status) != 0) result = 2;
                }
            }
            usleep(10000);
        }
        if (!done[2]) {
            printf("HANG attempt=%d read_fd=%d writers_exited=%d,%d\n",
                   attempt, *state, done[0], done[1]);
            result = 1;
        }
        for (int i = 0; i < 3; ++i) {
            if (!done[i]) {
                kill(children[i], SIGTERM);
                waitpid(children[i], NULL, 0);
            }
        }
        if (result) break;
    }
    unlink(paths[0]);
    unlink(paths[1]);
    rmdir(directory);
    munmap((void *)state, 4096);
    if (!result) puts("500 attempts completed without a hang");
    return result;
}

```
## Master still hangs: blocked read on fifo2, with no writer visible under the build user

Reproduced on unmodified nixpkgs master at
`52a7bd4ef33b9359d637ec9288255d6d8bd74449`.

Environment: `aarch64-darwin`, macOS `27.2` (`26B123`), Determinate Nix `3.22.3`
/ Nix `2.35.2`, sandbox disabled, diffoscope `335`, Python `3.14.8`, GNU diffutils
`3.12`.

### Exact blocked descriptor

A master-only diagnostic run restricted to `tests/comparators/test_elf.py` hung
in `test_obj_no_differences[4]`. The suffix is from diagnostic repetition, not
the original test definition.

I used a diagnostic-only DYLD interposer around the child's `read()` to record
the descriptor, requested count, and entry/return state in shared memory.
Recording the read state adds no per-read logging syscalls. A timer in pytest
inspected that state, the retained feeder objects, and `lsof` output:
```text
child: diff -a -U7 <temporary directory>/fifo1 <temporary directory>/fifo2
READ_STATE: pid=89108 fd=4 count=4096 in_read=1 last_result=0

fifo1 alive=False exception=None queue=[False]
fifo2 alive=False exception=None queue=[False]

COMMAND  PID    FD  TYPE  NODE      NAME
diff     89108  3r  FIFO  23611208  <temporary directory>/fifo1
diff     89108  4r  FIFO  23611209  <temporary directory>/fifo2
```
**The blocked call was `read(4, ..., 4096)`, and descriptor 4 was `fifo2`.**
`in_read=1` means the interposed call had entered and not returned; `last_result=0`
is the preceding completed read's result, not the blocked call's result.

Native sampling independently showed:
```text
main
  compare_files
    diff_2_files
      read_files
        slurp
          block_read
            traced_read
              read (libsystem_kernel.dylib)
```
All 875 samples ended in `read()`. The outer build timeout terminated the hang
after 120 seconds.

Both FIFO feeder threads had terminated without recorded exceptions. Their
`queue=[False]` results indicate the newline result, not the number of bytes
written.

Two successful `lsof` queries were made while the child was stuck:
```sh
lsof -n -P -p <pytest-pid>,<diff-pid>
lsof -n -P -u <build-user-uid>
```
Both listed only `diff`'s two **read-only** FIFO descriptors for these paths.
Neither pytest nor any other process visible under that build UID retained a
writer. This is not a privileged, system-wide proof that no other UID held one.

### Standalone reproduction without diffoscope, GNU diff, gnulib, or Python

I also reproduced a FIFO read stall in a standalone C program using only
ordinary libc calls. Its source, `fifo-reproducer.c`, is supplied separately
with this report.

For each attempt, it:

1. Starts one writer process per FIFO. Each writer retries
   `open(path, O_WRONLY | O_NONBLOCK)` on `ENXIO`, clears `O_NONBLOCK`, closes
   without writing data, and exits.
2. Starts a reader process that opens both FIFOs read-only, then calls
   `read(fd1, buffer, 4096)` followed by `read(fd2, buffer, 4096)`.
3. Checks child exit statuses and records which read the reader has reached.
   If the reader has not exited after approximately two seconds, it reports
   the state and terminates its own children.

The writer sequence follows the empty-input case of diffoscope's FIFO feeder.
There is no Python interpreter, GNU diff executable, gnulib code, or DYLD
interposer in this standalone reproduction.

Built with the toolchain from the same master revision, with
`-Wall -Wextra -O0`. Two executions produced:
```text
HANG attempt=6 read_fd=4 writers_exited=1,1
HANG attempt=119 read_fd=4 writers_exited=1,1
```
Both exited with status 1, the reproducer's deliberate hang-detection status.
In both, the first FIFO read had returned EOF, the reader had reached the second
FIFO read, and **both writer processes had already exited successfully**.
There is no writer descriptor left in either of those processes; the supervisor
never opens a FIFO.

To run the supplied source with an available C compiler:
```sh
cc -Wall -Wextra -O0 fifo-reproducer.c -o fifo-reproducer
./fifo-reproducer
```
It tries up to 500 iterations and cleans up its FIFOs and child processes.
The two observed attempt numbers are not a failure-rate estimate.

### Conclusion

The previously unknown blocked descriptor is now identified as `fifo2`'s
read-only fd 4. The master build's observable processes had no remaining FIFO
writer under the build UID.

More importantly, a similar second-FIFO EOF stall reproduces in pure C after
both writer processes exit. **Diffoscope, GNU diff/gnulib, and Python are not
required for that standalone failure.** The investigation can therefore focus
on Darwin's FIFO open/close/read synchronization and libc/kernel EOF behavior,
rather than only diffoscope's Python thread management.

This does not yet identify a specific Darwin kernel or libc defect, nor prove
that the standalone stall and the diffoscope hang have exactly the same root
cause. Only the macOS version above was tested, and instrumentation can change
timing. However, the standalone reproduction removes the major application-level
dependencies and makes the EOF/lifetime problem much easier to investigate.
