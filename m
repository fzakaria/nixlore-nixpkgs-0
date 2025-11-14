From: "IamTheCarl" <IamTheCarl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox-unwrapped: Coredumps in Kiosk mode
Date: Fri, 14 Nov 2025 07:31:13 +0000
Message-ID: <461489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461489
X-GitHub-Login: IamTheCarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I am attempting to run Firefox in Kiosk mode under the [cage Wayland compositor](https://search.nixos.org/packages?channel=25.05&show=cage&query=cage).
This works correctly under the 25.05 branch.
It segfaults under the [latest unstable branch](https://github.com/NixOS/nixpkgs/commit/3017dc9efd0bd8d55cc829e4a508858ea81f1a6b) as of writing this.

Note that Firefox on the latest unstable branch *not* in kiosk mode still works correctly.

### Steps to reproduce

1. Be on nightly branch.
2. Attempt to launch Firefox with the `--kiosk` flag:
    `${pkgs.firefox}/bin/firefox --new-instance --kiosk --private-window https://example.com`

### Expected behaviour

Firefox should open https://example.com in a boarderless window.

### Screenshots

_No response_

### Relevant log output
```console
Output of coredumpctl:

           PID: 8367 (crashreporter)
           UID: 0 (root)
           GID: 0 (root)
        Signal: 6 (ABRT)
     Timestamp: Fri 2025-11-14 07:00:27 UTC (8min ago)
  Command Line: /nix/store/415frqnwwczqgp0g4ggmr2cz99qw3fza-firefox-unwrapped-144.0.2/lib/firefox/crashreporter --memtest 1024 $'{
"timeout":{"secs":3,"nanos":0},"mem_lock_mode":"Resizable","allow_working_set_resize":true,"allow_multithread":true,"allow_early_t
ermination":true}'
    Executable: /nix/store/415frqnwwczqgp0g4ggmr2cz99qw3fza-firefox-unwrapped-144.0.2/lib/firefox/crashreporter
 Control Group: /user.slice/user-0.slice/session-82.scope
          Unit: session-82.scope
         Slice: user-0.slice
       Session: 82
     Owner UID: 0 (root)
       Boot ID: 9052f0601c32414f8efd8ded0e3ff52e
    Machine ID: 0975622b9da6435eb98a856f22be9e13
      Hostname: kiosk
       Storage: /var/lib/systemd/coredump/core.crashreporter.0.9052f0601c32414f8efd8ded0e3ff52e.8367.1763103627000000.zst (present
)
  Size on Disk: 468.4K
       Message: Process 8367 (crashreporter) of user 0 dumped core.
                
                Module libcap.so.2 without build-id.
                Module libbrotlicommon.so.1 without build-id.
                Module libXdmcp.so.6 without build-id.
                Module libXau.so.6 without build-id.
                Module libdatrie.so.1 without build-id.
                Module libxml2.so.16 without build-id.
                Module libjson-glib-1.0.so.0 without build-id.
                Module libexpat.so.1 without build-id.
                Module libbrotlidec.so.1 without build-id.
                Module libbz2.so.1 without build-id.
                Module libxcb-shm.so.0 without build-id.
                Module libxcb-render.so.0 without build-id.
                Module libxcb.so.1 without build-id.
                Module libXrender.so.1 without build-id.
                Module libgraphite2.so.3 without build-id.
                Module libfreetype.so.6 without build-id.
                Module libXinerama.so.1 without build-id.
                Module libXrandr.so.2 without build-id.
                Module libXcomposite.so.1 without build-id.
                Module libXdamage.so.1 without build-id.
                Module libXcursor.so.1 without build-id.
                Module libXext.so.6 without build-id.
                Module libxkbcommon.so.0 without build-id.
                Module libpcre2-8.so.0 without build-id.
                Module libffi.so.8 without build-id.
                Module libselinux.so.1 without build-id.
                Module libz.so.1 without build-id.
                Module libjpeg.so.62 without build-id.
                Module libpng16.so.16 without build-id.
                Module libthai.so.0 without build-id.
                Module libXfixes.so.3 without build-id.
                Module libtinysparql-3.0.so.0 without build-id.
                Module libX11.so.6 without build-id.
                Module libXi.so.6 without build-id.
                Module libepoxy.so.0 without build-id.
                Module libfribidi.so.0 without build-id.
                Module libfontconfig.so.1 without build-id.
                Module libpangoft2-1.0.so.0 without build-id.
                Module libharfbuzz.so.0 without build-id.
                Module libpangocairo-1.0.so.0 without build-id.
                Module libgcc_s.so.1 without build-id.
                Module libpango-1.0.so.0 without build-id.
                Stack trace of thread 8367:
                #0  0x00007efeeea9caac __pthread_kill_implementation (libc.so.6 + 0x9caac)
                #1  0x00007efeeea4190e raise (libc.so.6 + 0x4190e)
                #2  0x00007efeeea28942 abort (libc.so.6 + 0x28942)
                #3  0x000055b05fa74eba _ZN3std3sys3pal4unix14abort_internal17he2482adc4274a3feE (/nix/store/415frqnwwczqgp0g4ggmr2
cz99qw3fza-firefox-unwrapped-144.0.2/lib/firefox/crashreporter + 0x3f9eba)
                #4  0x000055b05fa745b9 _ZN3std7process5abort17h8b6219f796371508E (/nix/store/415frqnwwczqgp0g4ggmr2cz99qw3fza-fire
fox-unwrapped-144.0.2/lib/firefox/crashreporter + 0x3f95b9)
                #5  0x000055b05fa44aba _RNvCscghpTPd3huM_7___rustc12___rust_abort (/nix/store/415frqnwwczqgp0g4ggmr2cz99qw3fza-fir
efox-unwrapped-144.0.2/lib/firefox/crashreporter + 0x3c9aba)
                #6  0x000055b05fa77a6a _RNvCscghpTPd3huM_7___rustc18___rust_start_panic (/nix/store/415frqnwwczqgp0g4ggmr2cz99qw3f
za-firefox-unwrapped-144.0.2/lib/firefox/crashreporter + 0x3fca6a)
                #7  0x000055b05fa465ce _RNvCscghpTPd3huM_7___rustc10rust_panic (/nix/store/415frqnwwczqgp0g4ggmr2cz99qw3fza-firefo
x-unwrapped-144.0.2/lib/firefox/crashreporter + 0x3cb5ce)
                #8  0x000055b05fa46401 _ZN3std9panicking20rust_panic_with_hook17h58f026efd20e8c46E (/nix/store/415frqnwwczqgp0g4gg
mr2cz99qw3fza-firefox-unwrapped-144.0.2/lib/firefox/crashreporter + 0x3cb401)
                #9  0x000055b05fa700ca _ZN3std9panicking19begin_panic_handler28_$u7b$$u7b$closure$u7d$$u7d$17h3155368b6f60e02eE (/
nix/store/415frqnwwczqgp0g4ggmr2cz99qw3fza-firefox-unwrapped-144.0.2/lib/firefox/crashreporter + 0x3f50ca)
                #10 0x000055b05fa6f719 _ZN3std3sys9backtrace26__rust_end_short_backtrace17h94059a4f7b238955E (/nix/store/415frqnww
czqgp0g4ggmr2cz99qw3fza-firefox-unwrapped-144.0.2/lib/firefox/crashreporter + 0x3f4719)
                #11 0x000055b05fa45e7d _RNvCscghpTPd3huM_7___rustc17rust_begin_unwind (/nix/store/415frqnwwczqgp0g4ggmr2cz99qw3fza
-firefox-unwrapped-144.0.2/lib/firefox/crashreporter + 0x3cae7d)
                #12 0x000055b05fa91600 _ZN4core9panicking9panic_fmt17hcbc93d36a8855a76E (/nix/store/415frqnwwczqgp0g4ggmr2cz99qw3f
za-firefox-unwrapped-144.0.2/lib/firefox/crashreporter + 0x416600)
                #13 0x000055b05fa52f23 _ZN3std2io5stdio6_print17h36ab7234e31f1c83E (/nix/store/415frqnwwczqgp0g4ggmr2cz99qw3fza-fi
refox-unwrapped-144.0.2/lib/firefox/crashreporter + 0x3d7f23)
                #14 0x000055b05f84a7c0 _ZN13crashreporter11memory_test4main17hf82580e557790200E (/nix/store/415frqnwwczqgp0g4ggmr2
cz99qw3fza-firefox-unwrapped-144.0.2/lib/firefox/crashreporter + 0x1cf7c0)
                #15 0x000055b05f859ed6 _ZN13crashreporter4main17h468775ddcd8b0b23E (/nix/store/415frqnwwczqgp0g4ggmr2cz99qw3fza-fi
refox-unwrapped-144.0.2/lib/firefox/crashreporter + 0x1deed6)
                #16 0x000055b05f80b8e3 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h49ad041a0c720f45E (/nix/store/415frqn
wwczqgp0g4ggmr2cz99qw3fza-firefox-unwrapped-144.0.2/lib/firefox/crashreporter + 0x1908e3)
                #17 0x000055b05f80a629 _ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17he9c3ae4510e42f40E (/nix/store/415frq
nwwczqgp0g4ggmr2cz99qw3fza-firefox-unwrapped-144.0.2/lib/firefox/crashreporter + 0x18f629)
                #18 0x000055b05fa44bd5 _ZN3std2rt19lang_start_internal17h31ff5e63264bf70fE (/nix/store/415frqnwwczqgp0g4ggmr2cz99q
w3fza-firefox-unwrapped-144.0.2/lib/firefox/crashreporter + 0x3c9bd5)
                #19 0x000055b05f86df9f main (/nix/store/415frqnwwczqgp0g4ggmr2cz99qw3fza-firefox-unwrapped-144.0.2/lib/firefox/cra
shreporter + 0x1f2f9f)
                #20 0x00007efeeea2a4d8 __libc_start_call_main (libc.so.6 + 0x2a4d8)
                #21 0x00007efeeea2a59b __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a59b)
                #22 0x000055b05f7f47b5 _start (/nix/store/415frqnwwczqgp0g4ggmr2cz99qw3fza-firefox-unwrapped-144.0.2/lib/firefox/c
rashreporter + 0x1797b5)
                ELF object binary architecture: AMD x86-64
```
### Additional context

My flake and lock file, if they are helpful:
[flake..tar.gz](https://github.com/user-attachments/files/23541939/flake.tar.gz)

Sorry it's a bit messy. I'm in the middle of writing a tutorial and this is one of the demos.

### System metadata

I'm deploying this remotely over ssh. I'm not sure if you wanted that ran on the system I'm deploying from or the system I'm deploying to, so I'll give you both.

Target system:
```
[root@kiosk:~]# nix-shell -p nix-info --run "nix-info -m"
error:
       … while calling the 'import' builtin
         at «string»:1:18:
            1| {...}@args: with import <nixpkgs> args; (pkgs.runCommandCC or pkgs.runCommand) "shell" { buildInputs = [ (nix-info)
 ]; } ""
             |                  ^

       … while realising the context of a path

       … while calling the 'findFile' builtin
         at «string»:1:25:
            1| {...}@args: with import <nixpkgs> args; (pkgs.runCommandCC or pkgs.runCommand) "shell" { buildInputs = [ (nix-info)
 ]; } ""
             |                         ^

       error: experimental Nix feature 'flakes' is disabled; add '--extra-experimental-features flakes' to enable it
```
Deploying system:
```
[thecarl@the-carl-tower:~/Projects/ros_assistant_book/demos/first_project]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.05 (Warbler), 25.05.20251110.c244830`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/y49qqnpqd04nkkanxrq1x637qa61ckpg-source`
```
### Notify maintainers

@lovesegfault
@mweinelt
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/461489
