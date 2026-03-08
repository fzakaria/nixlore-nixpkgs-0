From: "tennysontbardwell" <tennysontbardwell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rWrapper: makeWrapper too slow for many packages
Date: Sun, 08 Mar 2026 18:59:33 +0000
Message-ID: <497990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497990
X-GitHub-Login: tennysontbardwell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

I noticed that `R` is slow to start up (15s on my Mac M3 Pro machine, even with sequential attempts). I alleviated the issue by overriding `makeWrapper` to `makeBinaryWrapper`.

Consider making this the default.

Note: This issue has been noticed before with other packages ([example](https://discourse.nixos.org/t/plasma-emojier-is-very-slow-makeqtwrapper-is-accidentally-quadratic/27160))

### Steps to reproduce

Install many packages ([my config](https://github.com/tennysontbardwell/public/blob/2a14bbcc904fb5bacb9444e54f8ea63c8945f11b/dotfiles/nix/.config/nix/r.nix#L13-L134)) using `rWrapper` as such:
```nix
myREnv = pkgs.rWrapper.override{
   packages = myRPackages;
 };
```
Run `time R --help`. Observe slow startup time with high CPU usage. Note that neither `--no-environ` nor `--no-restore` helps. Further, run
```bash
$ R --help &
PID=$!
sleep 1
/usr/bin/sample $PID 3
```
And observe a call graph heavy with bash string manipulation (see log output below)

### Expected behaviour

`R --help` finishes in <1 sec

### Screenshots

_No response_

### Relevant log output
```console
$ R --help &
PID=$!
sleep 1
/usr/bin/sample $PID 3
[1] 54411
Sampling process 54411 for 3 seconds with 1 millisecond of run time between samples
Sampling completed, processing symbols...
Sample analysis of process 54411 written to file /tmp/bash_2026-03-08_132952_xQ9V.sample.txt

Analysis of sampling bash (pid 54411) every 1 millisecond
Process:         bash [54411]
Path:            /Volumes/VOLUME/*/bash
Load Address:    0x104f1c000
Identifier:      bash
Version:         0
Code Type:       ARM64
Platform:        macOS
Parent Process:  zsh [66061]
Target Type:     live task

Date/Time:       2026-03-08 13:29:52.288 -0500
Launch Time:     2026-03-08 13:29:51.203 -0500
OS Version:      macOS 26.3 (25D125)
Report Version:  7
Analysis Tool:   /usr/bin/sample

Physical footprint:         4080K
Physical footprint (peak):  4080K
Idle exit:                  untracked
----

Call graph:
    2573 Thread_22112761   DispatchQueue_1: com.apple.main-thread  (serial)
      2573 start  (in dyld) + 7184  [0x185ea9d54]
        2573 main  (in bash) + 5276  [0x104f20ae4]
          2573 reader_loop  (in bash) + 788  [0x104f2237c]
            2573 execute_command  (in bash) + 116  [0x104f368c0]
              2573 execute_command_internal  (in bash) + 3380  [0x104f3768c]
                2573 execute_simple_command  (in bash) + 3392  [0x104f3961c]
                  2573 expand_word_list_internal  (in bash) + 2912  [0x104f682ec]
                    2573 do_assignment_internal  (in bash) + 216  [0x104f5e4b4]
                      2573 expand_string_if_necessary  (in bash) + 460  [0x104f6880c]
                        2573 expand_string_assignment  (in bash) + 124  [0x104f5eefc]
                          2572 expand_word_internal  (in bash) + 2212  [0x104f618f0]
                          + 2571 param_expand  (in bash) + 2144  [0x104f69aa8]
                          + ! 2555 parameter_brace_expand  (in bash) + 5756  [0x104f6ba90]
                          + ! : 2553 parameter_brace_remove_pattern  (in bash) + 328  [0x104f6e488]
                          + ! : | 2546 remove_pattern  (in bash) + 564  [0x104f70978]
                          + ! : | + 2540 internal_wstrmatch  (in bash) + 44  [0x104fa653c]
                          + ! : | + ! 2540 wcslen  (in libsystem_c.dylib) + 4,16  [0x186123944,0x186123950]
                          + ! : | + 3 gmatch_wc  (in bash) + 8  [0x104fa658c]
                          + ! : | + 3 internal_wstrmatch  (in bash) + 56  [0x104fa6548]
                          + ! : | +   3 wcslen  (in libsystem_c.dylib) + 16,4  [0x186123950,0x186123944]
                          + ! : | 5 remove_pattern  (in bash) + 144  [0x104f707d4]
                          + ! : | + 4 xdupmbstowcs  (in bash) + 492  [0x104fa8c48]
                          + ! : | + ! 4 _UTF8_mbsnrtowcs  (in libsystem_c.dylib) + 264,324  [0x1861238a8,0x1861238e4]
                          + ! : | + 1 xdupmbstowcs  (in bash) + 636  [0x104fa8cd8]
                          + ! : | +   1 _UTF8_mbsnrtowcs  (in libsystem_c.dylib) + 156  [0x18612383c]
                          + ! : | 2 gmatch_wc  (in bash) + 5480  [0x104fa7aec]
                          + ! : 2 parameter_brace_remove_pattern  (in bash) + 480  [0x104f6e520]
                          + ! :   2 quote_escapes_internal  (in bash) + 280,556  [0x104f63984,0x104f63a98]
                          + ! 10 parameter_brace_expand  (in bash) + 2780  [0x104f6aef0]
                          + ! : 10 parameter_brace_expand_word  (in bash) + 1568  [0x104f6d328]
                          + ! :   10 quote_escapes_internal  (in bash) + 256,280,...  [0x104f6396c,0x104f63984,...]
                          + ! 3 parameter_brace_expand  (in bash) + 6092  [0x104f6bbe0]
                          + ! : 3 pat_subst  (in bash) + 452  [0x104f66300]
                          + ! :   2 match_upattern  (in bash) + 436  [0x104f68a7c]
                          + ! :   | 2 xstrmatch  (in bash) + 356  [0x104fa7ec8]
                          + ! :   |   2 gmatch  (in bash) + 5632,5816  [0x104fa5e54,0x104fa5f0c]

ℹ️: above output is truncated
```
### Additional context

This config:
```nix
  # myREnv = pkgs.rWrapper.override{
  #   packages = myRPackages;
  # };
  myREnv =
    (pkgs.rWrapper.override {
      packages = myRPackages;
    }).overrideAttrs
      (old: {
        nativeBuildInputs = [ pkgs.makeBinaryWrapper ];
      });
```
Causes `R --help` to finish in < 0.02s.

Disclaimer: AI assisted me in writing the above nix config. It looks sensible to me, and works, but I'm not sure if this is the appropriate way to override `makeWrapper`.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.3.0, macOS 26.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.15.1) 2.33.0`
 - nixpkgs: `/nix/store/ky7q5vm0kgv6qbq5gfzmv1ki79qr4q0z-source`

### Notify maintainers

@jbedo @timokau @7c6f434c @collares

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/497990
