From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: fish
Date: Wed, 01 Oct 2025 01:56:58 +0000
Message-ID: <447625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447625
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

- build *fish*

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
pexpects/autosuggest.py                            FAILED   13933 ms
Failed to match pattern: prompt 16
autosuggest.py:74: timeout from expect_prompt(">cd problems/\r\n")

Escaped buffer:


When written to the tty, this looks like:
<-------

(no trailing newline)------->

Last 10 messages:
OUTPUT    6315.20 ms (Line 65): >cd Projects/myproject\r\n
OUTPUT    +102.13 ms (Line 65): prompt 13>
 INPUT      +3.27 ms (Line 20): cd ../..\n
OUTPUT      +3.68 ms (Line 21): prompt 14>
 INPUT      +1.79 ms (Line 20): mkdir problems\n
OUTPUT    +499.79 ms (Line 21): prompt 15>
 INPUT      +1.01 ms (Line 72): cd pro
 INPUT    +500.79 ms (Line 15): \x1b[C
 INPUT      +0.76 ms (Line 16): \n
OUTPUT      +3.22 ms (Line 74): >cd problems/\r\n

Tmpdir is /build/fishtest-root-nw8jsap1/fishtest-abza0igx
pexpects/fg.py                                     FAILED   14500 ms
Traceback (most recent call last):
  File "/build/source/tests/pexpect_helper.py", line 238, in expect_re
    self.spawn.expect(pat, **kwargs)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
  File "/nix/store/nk1n3p9k1liii38c9fmykszxan8c850b-python3-3.13.7-env/lib/python3.13/site-packages/pexpect/spawnbase.py", line 354, in expect
    return self.expect_list(compiled_pattern_list,
           ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^
            timeout, searchwindowsize, async_)
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/nk1n3p9k1liii38c9fmykszxan8c850b-python3-3.13.7-env/lib/python3.13/site-packages/pexpect/spawnbase.py", line 383, in expect_list
    return exp.expect_loop(timeout)
           ~~~~~~~~~~~~~~~^^^^^^^^^
  File "/nix/store/nk1n3p9k1liii38c9fmykszxan8c850b-python3-3.13.7-env/lib/python3.13/site-packages/pexpect/expect.py", line 181, in expect_loop
    return self.timeout(e)
           ~~~~~~~~~~~~^^^
  File "/nix/store/nk1n3p9k1liii38c9fmykszxan8c850b-python3-3.13.7-env/lib/python3.13/site-packages/pexpect/expect.py", line 144, in timeout
    raise exc
pexpect.exceptions.TIMEOUT: Timeout exceeded.
<pexpect.pty_spawn.spawn object at 0x7fffe9254830>
command: /build/source/build/fish
args: [b'/build/source/build/fish']
buffer (last 100 chars): ''
before (last 100 chars): ''
after: <class 'pexpect.exceptions.TIMEOUT'>
match: None
match_index: None
exitstatus: None
flag_eof: False
pid: 4473
child_fd: 5
closed: False
timeout: 5
delimiter: <class 'pexpect.exceptions.EOF'>
logfile: None
logfile_read: None
logfile_send: None
maxread: 2000
ignorecase: False
searchwindowsize: None
delaybeforesend: None
delayafterclose: 0.1
delayafterterminate: 0.1
searcher: searcher_re:
    0: re.compile('prompt 10>')

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/nk1n3p9k1liii38c9fmykszxan8c850b-python3-3.13.7-env/lib/python3.13/site-packages/pexpect/pty_spawn.py", line 23, in _wrap_ptyprocess_err
    yield
  File "/nix/store/nk1n3p9k1liii38c9fmykszxan8c850b-python3-3.13.7-env/lib/python3.13/site-packages/pexpect/pty_spawn.py", line 328, in close
    self.ptyproc.close(force=force)
    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^
  File "/nix/store/nk1n3p9k1liii38c9fmykszxan8c850b-python3-3.13.7-env/lib/python3.13/site-packages/ptyprocess/ptyprocess.py", line 406, in close
    raise PtyProcessError('Could not terminate the child.')
ptyprocess.util.PtyProcessError: Could not terminate the child.

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/build/source/tests/pexpects/fg.py", line 75, in <module>
    expect_prompt()
    ~~~~~~~~~~~~~^^
  File "/build/source/tests/pexpect_helper.py", line 278, in expect_prompt
    self.expect_re(
    ~~~~~~~~~~~~~~^
        get_prompt_re(self.prompt_counter),
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        pat_desc="prompt %d" % self.prompt_counter,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/build/source/tests/pexpect_helper.py", line 257, in expect_re
    self.report_exception_and_exit(pat_desc, unmatched, err)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/tests/pexpect_helper.py", line 290, in report_exception_and_exit
    self.spawn.close()
    ~~~~~~~~~~~~~~~~^^
  File "/nix/store/nk1n3p9k1liii38c9fmykszxan8c850b-python3-3.13.7-env/lib/python3.13/site-packages/pexpect/pty_spawn.py", line 325, in close
    with _wrap_ptyprocess_err():
         ~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/lib/python3.13/contextlib.py", line 162, in __exit__
    self.gen.throw(value)
    ~~~~~~~~~~~~~~^^^^^^^
  File "/nix/store/nk1n3p9k1liii38c9fmykszxan8c850b-python3-3.13.7-env/lib/python3.13/site-packages/pexpect/pty_spawn.py", line 25, in _wrap_ptyprocess_err
    raise ExceptionPexpect(*e.args)
pexpect.exceptions.ExceptionPexpect: Could not terminate the child.
Tmpdir is /build/fishtest-root-nw8jsap1/fishtest-2xa8i9cr
pexpects/wait.py                                   FAILED   14131 ms
Traceback (most recent call last):
  File "/build/source/tests/pexpect_helper.py", line 238, in expect_re
    self.spawn.expect(pat, **kwargs)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
  File "/nix/store/nk1n3p9k1liii38c9fmykszxan8c850b-python3-3.13.7-env/lib/python3.13/site-packages/pexpect/spawnbase.py", line 354, in expect
    return self.expect_list(compiled_pattern_list,
           ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^
            timeout, searchwindowsize, async_)
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/nk1n3p9k1liii38c9fmykszxan8c850b-python3-3.13.7-env/lib/python3.13/site-packages/pexpect/spawnbase.py", line 383, in expect_list
    return exp.expect_loop(timeout)
           ~~~~~~~~~~~~~~~^^^^^^^^^
  File "/nix/store/nk1n3p9k1liii38c9fmykszxan8c850b-python3-3.13.7-env/lib/python3.13/site-packages/pexpect/expect.py", line 181, in expect_loop
    return self.timeout(e)
           ~~~~~~~~~~~~^^^
  File "/nix/store/nk1n3p9k1liii38c9fmykszxan8c850b-python3-3.13.7-env/lib/python3.13/site-packages/pexpect/expect.py", line 144, in timeout
    raise exc
pexpect.exceptions.TIMEOUT: Timeout exceeded.
<pexpect.pty_spawn.spawn object at 0x7fffe934acf0>
command: /build/source/build/fish
args: [b'/build/source/build/fish']
buffer (last 100 chars): '\r\rprompt 18>'
before (last 100 chars): '\r\rprompt 18>'
after: <class 'pexpect.exceptions.TIMEOUT'>
match: None
match_index: None
exitstatus: None
flag_eof: False
pid: 4509
child_fd: 5
closed: False
timeout: 5
delimiter: <class 'pexpect.exceptions.EOF'>
logfile: None
logfile_read: None
logfile_send: None
maxread: 2000
ignorecase: False
searchwindowsize: None
delaybeforesend: None
delayafterclose: 0.1
delayafterterminate: 0.1
searcher: searcher_re:
    0: re.compile('prompt 19>')

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/nk1n3p9k1liii38c9fmykszxan8c850b-python3-3.13.7-env/lib/python3.13/site-packages/pexpect/pty_spawn.py", line 23, in _wrap_ptyprocess_err
    yield
  File "/nix/store/nk1n3p9k1liii38c9fmykszxan8c850b-python3-3.13.7-env/lib/python3.13/site-packages/pexpect/pty_spawn.py", line 328, in close
    self.ptyproc.close(force=force)
    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^
  File "/nix/store/nk1n3p9k1liii38c9fmykszxan8c850b-python3-3.13.7-env/lib/python3.13/site-packages/ptyprocess/ptyprocess.py", line 406, in close
    raise PtyProcessError('Could not terminate the child.')
ptyprocess.util.PtyProcessError: Could not terminate the child.

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/build/source/tests/pexpects/wait.py", line 73, in <module>
    expect_prompt()
    ~~~~~~~~~~~~~^^
  File "/build/source/tests/pexpect_helper.py", line 278, in expect_prompt
    self.expect_re(
    ~~~~~~~~~~~~~~^
        get_prompt_re(self.prompt_counter),
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        pat_desc="prompt %d" % self.prompt_counter,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/build/source/tests/pexpect_helper.py", line 257, in expect_re
    self.report_exception_and_exit(pat_desc, unmatched, err)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/tests/pexpect_helper.py", line 290, in report_exception_and_exit
    self.spawn.close()
    ~~~~~~~~~~~~~~~~^^
  File "/nix/store/nk1n3p9k1liii38c9fmykszxan8c850b-python3-3.13.7-env/lib/python3.13/site-packages/pexpect/pty_spawn.py", line 325, in close
    with _wrap_ptyprocess_err():
         ~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/lib/python3.13/contextlib.py", line 162, in __exit__
    self.gen.throw(value)
    ~~~~~~~~~~~~~~^^^^^^^
  File "/nix/store/nk1n3p9k1liii38c9fmykszxan8c850b-python3-3.13.7-env/lib/python3.13/site-packages/pexpect/pty_spawn.py", line 25, in _wrap_ptyprocess_err
    raise ExceptionPexpect(*e.args)
pexpect.exceptions.ExceptionPexpect: Could not terminate the child.
Tmpdir is /build/fishtest-root-nw8jsap1/fishtest-dwshys5u
pexpects/bind.py                                   FAILED   14759 ms
Traceback (most recent call last):
  File "/build/source/tests/pexpect_helper.py", line 238, in expect_re
    self.spawn.expect(pat, **kwargs)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
  File "/nix/store/nk1n3p9k1liii38c9fmykszxan8c850b-python3-3.13.7-env/lib/python3.13/site-packages/pexpect/spawnbase.py", line 354, in expect
    return self.expect_list(compiled_pattern_list,
           ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^
            timeout, searchwindowsize, async_)
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/nk1n3p9k1liii38c9fmykszxan8c850b-python3-3.13.7-env/lib/python3.13/site-packages/pexpect/spawnbase.py", line 383, in expect_list
    return exp.expect_loop(timeout)
           ~~~~~~~~~~~~~~~^^^^^^^^^
  File "/nix/store/nk1n3p9k1liii38c9fmykszxan8c850b-python3-3.13.7-env/lib/python3.13/site-packages/pexpect/expect.py", line 181, in expect_loop
    return self.timeout(e)
           ~~~~~~~~~~~~^^^
  File "/nix/store/nk1n3p9k1liii38c9fmykszxan8c850b-python3-3.13.7-env/lib/python3.13/site-packages/pexpect/expect.py", line 144, in timeout
    raise exc
pexpect.exceptions.TIMEOUT: Timeout exceeded.
<pexpect.pty_spawn.spawn object at 0x7fffe9357230>
command: /build/source/build/fish
args: [b'/build/source/build/fish']
buffer (last 100 chars): '\r[I] prompt 26>echo \r[I] prompt 26>echo j\r[I] prompt 26>echo j\r[I] prompt 26>echo j'
before (last 100 chars): '\r[I] prompt 26>echo \r[I] prompt 26>echo j\r[I] prompt 26>echo j\r[I] prompt 26>echo j'
after: <class 'pexpect.exceptions.TIMEOUT'>
match: None
match_index: None
exitstatus: None
flag_eof: False
pid: 4421
child_fd: 5
closed: False
timeout: 5
delimiter: <class 'pexpect.exceptions.EOF'>
logfile: None
logfile_read: None
logfile_send: None
maxread: 2000
ignorecase: False
searchwindowsize: None
delaybeforesend: None
delayafterclose: 0.1
delayafterterminate: 0.1
searcher: searcher_re:
    0: re.compile('jk')

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/nk1n3p9k1liii38c9fmykszxan8c850b-python3-3.13.7-env/lib/python3.13/site-packages/pexpect/pty_spawn.py", line 23, in _wrap_ptyprocess_err
    yield
  File "/nix/store/nk1n3p9k1liii38c9fmykszxan8c850b-python3-3.13.7-env/lib/python3.13/site-packages/pexpect/pty_spawn.py", line 328, in close
    self.ptyproc.close(force=force)
    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^
  File "/nix/store/nk1n3p9k1liii38c9fmykszxan8c850b-python3-3.13.7-env/lib/python3.13/site-packages/ptyprocess/ptyprocess.py", line 406, in close
    raise PtyProcessError('Could not terminate the child.')
ptyprocess.util.PtyProcessError: Could not terminate the child.

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/build/source/tests/pexpects/bind.py", line 241, in <module>
    expect_prompt("jk")
    ~~~~~~~~~~~~~^^^^^^
  File "/build/source/tests/pexpect_helper.py", line 275, in expect_prompt
    self.expect_re(*args, **kwargs)
    ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
  File "/build/source/tests/pexpect_helper.py", line 257, in expect_re
    self.report_exception_and_exit(pat_desc, unmatched, err)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/tests/pexpect_helper.py", line 290, in report_exception_and_exit
    self.spawn.close()
    ~~~~~~~~~~~~~~~~^^
  File "/nix/store/nk1n3p9k1liii38c9fmykszxan8c850b-python3-3.13.7-env/lib/python3.13/site-packages/pexpect/pty_spawn.py", line 325, in close
    with _wrap_ptyprocess_err():
         ~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/lib/python3.13/contextlib.py", line 162, in __exit__
    self.gen.throw(value)
    ~~~~~~~~~~~~~~^^^^^^^
  File "/nix/store/nk1n3p9k1liii38c9fmykszxan8c850b-python3-3.13.7-env/lib/python3.13/site-packages/pexpect/pty_spawn.py", line 25, in _wrap_ptyprocess_err
    raise ExceptionPexpect(*e.args)
pexpect.exceptions.ExceptionPexpect: Could not terminate the child.
Tmpdir is /build/fishtest-root-nw8jsap1/fishtest-jb1shmfh
pexpects/signals.py                                PASSED   19611 ms
checks/sphinx-html.fish                            PASSED   29571 ms
checks/check-all-fish-files.fish                   PASSED   36367 ms
checks/sphinx-man.fish                             PASSED   39714 ms
pexpects/bind_mode_events.py                       PASSED   41652 ms
174 / 178 passed (29 skipped)
Failed tests:
    pexpects/autosuggest.py
    pexpects/fg.py
    pexpects/wait.py
    pexpects/bind.py
FAILED: [code=1] CMakeFiles/fish_run_tests /build/source/build/CMakeFiles/fish_run_tests 
cd /build/source && /build/source/tests/test_driver.py /build/source/build && env FISH_BUILD_DIR=/build/source/build PREFIX=/nix/store/5gh0qrmb0x9ablagjzg9pprgvibyrzn7-fish-4.1.1 CMAKE=1 DOCDIR=/nix/store/m3ja53ajva1agfmpjvcrljik2667p0mb-fish-4.1.1-doc/share/doc/fish DATADIR=/nix/store/5gh0qrmb0x9ablagjzg9pprgvibyrzn7-fish-4.1.1/share SYSCONFDIR=/nix/store/5gh0qrmb0x9ablagjzg9pprgvibyrzn7-fish-4.1.1/etc BINDIR=/nix/store/5gh0qrmb0x9ablagjzg9pprgvibyrzn7-fish-4.1.1/bin CARGO_TARGET_DIR=/build/source/build/cargo/build CARGO_BUILD_RUSTC=/nix/store/hcginxlb1vivl6v6vjmi61s96082270d-rustc-wrapper-1.89.0/bin/rustc RUSTFLAGS=\  cargo test --no-default-features --workspace --target-dir /build/source/build/cargo/build/x86_64-unknown-linux-gnu --target x86_64-unknown-linux-gnu --lib
ninja: build stopped: subcommand failed.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.49, NixOS, 25.11 (Xantusia), 25.11.20250928.647e5c1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/misile/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/misile/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/misile/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/misile/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/23a2fc0ha64j2ygaq8b9gaqc5sb0whf7-lix-2.93.3/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/lsdw9m87nam4syiycx607yjf1b8v9zir-source`

### Notify maintainers

@adamcstephens @cole-h @winterqt @SigmaSquadron @R-VdP

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/447625
