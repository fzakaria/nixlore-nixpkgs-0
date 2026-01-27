From: "WiredMic" <WiredMic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: speech-tools: Does not compile with gcc 15
Date: Tue, 27 Jan 2026 21:26:40 +0000
Message-ID: <484513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484513
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When I tried to use `speech-tools` in packaging `festival`, then `speech-tools` would not compile.
```
error: Cannot build '/nix/store/hlb05mkjvr40d6slalnn813yg1bhnir0-speech_tools-2.5.0.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/ykmp5ji0a8bxdhs5ynzzwnm0034rp6z3-speech_tools-2.5.0
       Last 25 log lines:
       >   835 |         match = strncmp;
       >       |               ^
       > In file included from editline.h:70:
       > /nix/store/dj43clc5ff7jjnfmhbaj6q4q0h8kpfpm-glibc-2.40-66-dev/include/string.h:159:12: note: 'strncmp' declared here
       >   159 | extern int strncmp (const char *__s1, const char *__s2, size_t __n)
       >       |            ^~~~~~~
       > editline.c:839:15: error: assignment to 'int (*)(void)' from incompatible pointer type 'int (*)(char *, char *, int)' [-Wincompatible-pointer-types]
       >   839 |         match = substrcmp;
       >       |               ^
       > editline.c:801:12: note: 'substrcmp' declared here
       >   801 | STATIC int substrcmp(char *text, char *pat, int len)
       >       |            ^~~~~~~~~
       > editline.c:845:14: error: too many arguments to function 'match'; expected 0, have 3
       >   845 |         if ((*match)((char *)H.Lines[H.Pos], pat, len) == 0)
       >       |             ~^~~~~~~ ~~~~~~~~~~~~~~~~~~~~~~
       > editline.c: In function 'add_history':
       > editline.c:1385:1: warning: old-style function definition [-Wold-style-definition]
       >  1385 | add_history(p)
       >       | ^~~~~~~~~~~
       > editline.c: In function 'TTYflush':
       > editline.c:241:19: warning: ignoring return value of 'write' declared with attribute 'warn_unused_result' [-Wunused-result]
       >   241 |             (void)write(1, Screen, ScreenCount);
       >       |                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > make[1]: *** [../config/rules/c.mak:63: editline.o] Error 1
       > make: *** [config/rules/targets.mak:57: siod] Error 2
```

# Other Bug Reports
There is also a bug report in debian.
https://alioth-lists.debian.net/pipermail/pkg-a11y-devel/Week-of-Mon-20250217/005449.html
https://lists.gnu.org/archive/html/bug-readline/2025-05/msg00001.html



### Steps to reproduce

```
nix-shell -I nixpkgs=channel:nixos-unstable -p speech-tools  
```

### Expected behaviour

I should have entered a shell with speech-tools available

### Screenshots

_No response_

### Relevant log output

```console
[hlb05mkjvr40d6slalnn813yg1bhnir0-speech_tools-2.5.0.drv.txt](https://github.com/user-attachments/files/24894824/hlb05mkjvr40d6slalnn813yg1bhnir0-speech_tools-2.5.0.drv.txt)
```

### Additional context

_No response_

### System metadata

```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.6, NixOS, 26.05 (Yarara), 26.05.20260121.88d3861`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/m6ji2a8jp7w4ck7vvrjh4grs4p3n7r26-source`
```

### Notify maintainers

@7c6f434c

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
GitHub: https://github.com/NixOS/nixpkgs/issues/484513
