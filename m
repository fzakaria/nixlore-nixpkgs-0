From: "leonschoorl" <leonschoorl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pulsar: crashes on nixos-26.05 and its crash reporter is broken
Date: Thu, 18 Jun 2026 13:44:35 +0000
Message-ID: <532987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532987
X-GitHub-Login: leonschoorl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

After switching from nixos-25.11 to nixos-26.05 pulsar doesn't to work anymore.
Instead it crashed :(
This also happen when running pulsar in safe mode, or when removing `$HOME/.pulsar` (so it can there is no outdated stuff in there)

It seems that pulsar is shipped with a crash reporter, which it attempts to start.
But that fails because it seems that the crash reporter isn't packaged correctly to run in the NixOS environment.

This look to be a problem with the pulsar-1.132.1 package, not with the nixos-26.05 environment.
As was able to run pulsar-1.129.0 from nixos-25.11 correctly inside the nixos-26.05 environment.

### Steps to reproduce

Be running nixos-26.05
```
$ nix-shell -p pulsar
[nix-shell:~]$ pulsar --version
Pulsar  : 1.132.1
Electron: 30.5.1
Chrome  : 124.0.6367.243
Node    : 20.16.0
[nix-shell:~]$ pulsar 
[nix-shell:~]$ 
 < wait a while, pulsar starts and crashes in the background, it take a while for an error to be printed >

/nix/store/lpv709fylb0g5zvbg7p0xfj65ryibixb-pulsar-1.132.1/opt/Pulsar/resources/.pulsar.sh-wrapped: line 291: 10670 Trace/breakpoint trap      (core dumped) nohup "$PULSAR_EXECUTABLE" --executed-from="$(pwd)" --pid=$$ "$@" --no-sandbox > "$ATOM_HOME/nohup.out" 2>&1
Starting crash reporter; crash reports will be saved to /home/leon/.pulsar/crashdumps
Could not start dynamically linked executable: /nix/store/lpv709fylb0g5zvbg7p0xfj65ryibixb-pulsar-1.132.1/opt/Pulsar/chrome_crashpad_handler
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
```
### Expected behaviour

I expect the editor to not crash.
And when it does crash I'd expect the crash reporter to start, instead of failing

### Screenshots

_No response_

### Relevant log output
```console
systemd-coredump did capture a coredump of the crash, but it doesn't very helpful:

[nix-shell:~]$ coredumpctl debug /nix/store/lpv709fylb0g5zvbg7p0xfj65ryibixb-pulsar-1.132.1/opt/Pulsar/pulsar
           PID: 11001 (pulsar)
           UID: 1000 (leon)
           GID: 100 (users)
        Signal: 5 (TRAP)
     Timestamp: Thu 2026-06-18 14:22:06 CEST (24min ago)
  Command Line: $'/nix/store/lpv709fylb0g5zvbg7p0xfj65ryibixb-pulsar-1.132.1/opt/Pulsar/pulsar --executed-from=/home/leon --pid=10992 --no-sandbox'
    Executable: /nix/store/lpv709fylb0g5zvbg7p0xfj65ryibixb-pulsar-1.132.1/opt/Pulsar/pulsar
 Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/app-org.gnome.Terminal.slice/vte-spawn-4cd4858d-a1cd-4cdf-9174-52f6b11d1f3b.scope
          Unit: user@1000.service
     User Unit: vte-spawn-4cd4858d-a1cd-4cdf-9174-52f6b11d1f3b.scope
         Slice: user-1000.slice
     Owner UID: 1000 (leon)
       Boot ID: efd975985a6c45ebae0d7534868c843f
    Machine ID: 8c84451698124644b91328ccba5e1377
      Hostname: achterin
       Storage: /var/lib/systemd/coredump/core.pulsar.1000.efd975985a6c45ebae0d7534868c843f.11001.1781785326000000.zst (truncated)
  Size on Disk: 7.9M
       Message: Process 11001 (pulsar) of user 1000 dumped core.
                
                Stack trace of thread 11001:
                #0  0x00005ce366ab6bb6 n/a (n/a + 0x0)
                ELF object binary architecture: AMD x86-64
GNU gdb (GDB) 17.1
Copyright (C) 2025 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.
Type "show copying" and "show warranty" for details.
This GDB was configured as "x86_64-unknown-linux-gnu".
Type "show configuration" for configuration details.
For bug reporting instructions, please see:
<https://www.gnu.org/software/gdb/bugs/>.
Find the GDB manual and other documentation resources online at:
    <http://www.gnu.org/software/gdb/documentation/>.

For help, type "help".
Type "apropos word" to search for commands related to "word"...
Reading symbols from /nix/store/lpv709fylb0g5zvbg7p0xfj65ryibixb-pulsar-1.132.1/opt/Pulsar/pulsar...
(No debugging symbols found in /nix/store/lpv709fylb0g5zvbg7p0xfj65ryibixb-pulsar-1.132.1/opt/Pulsar/pulsar)

⚠️ warning: BFD: warning: /tmp/nix-shell-10524-2073668936/coredump-2V5oRK has a segment extending past end of file
[New LWP 11001]
[New LWP 11013]
[New LWP 11006]
[New LWP 11002]
[New LWP 11008]
[New LWP 11010]
[New LWP 11005]
[New LWP 11015]
[New LWP 11007]
[New LWP 11014]
[New LWP 11009]
[New LWP 11012]
[New LWP 11016]
[New LWP 11011]

⚠️ warning: failed to parse execution context from corefile: Cannot access memory at address 0x7ffe9c81cfa8
❌️ Failed to read a valid object file image from memory.
Core was generated by `/nix/store/lpv709fylb0g5zvbg7p0xfj65ryibixb-pulsar-1.132.1/opt/Pulsar/pulsar --'.
Program terminated with signal SIGTRAP, Trace/breakpoint trap.
#0  0x00005ce366ab6bb6 in ?? ()
[Current thread is 1 (LWP 11001)]
(gdb) thread apply all bt

Thread 14 (LWP 11011):
#0  0x000077f85a8a6922 in ?? ()
Backtrace stopped: Cannot access memory at address 0x77f8545f6e78

Thread 13 (LWP 11016):
#0  0x000077f85a8a6922 in ?? ()
Backtrace stopped: Cannot access memory at address 0x77f858d662f8
[...]

Although that might be normal behavior, I'm not sure.
Any help debugging this would be greatly appreciated.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.35, NixOS, 26.05 (Yarara), 26.05.1947.a0374025a863`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/rdqvmws9k0ia6h2v27csqmcs0pb3alrj-nixos-26.05/nixos`

### Notify maintainers

@bryango
@pbsds
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/532987
