From: "binarynoise" <binarynoise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fsnotifier: frequent crashes
Date: Thu, 05 Nov 2026 20:16:18 +0000
Message-ID: <583770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583770
X-GitHub-Login: binarynoise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Frequent notifications about `fsnotifier` crashes while using Jetbrains-IDEs
```
           PID: 91315 (fsnotifier)
           TID: 91315 (fsnotifier)
           UID: 1000 (me)
           GID: 100 (users)
        Signal: 11 (SEGV) si_code: SEGV_MAPERR
     Timestamp: Thu 2026-11-05 20:10:00 CET (3s ago)
  Command Line: /nix/store/n5xglznvzanim5jwz3a619zhj4p9zq7g-intellij-idea-2026.2.4/intellij-idea/bin/fsnotifier
    Executable: /nix/store/n5xglznvzanim5jwz3a619zhj4p9zq7g-intellij-idea-2026.2.4/intellij-idea/bin/fsnotifier
 Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/app-intellij\x2didea@4eba913bc68144f9a7222e1b7d00bdab.service
          Unit: user@1000.service
     User Unit: app-intellij\x2didea@4eba913bc68144f9a7222e1b7d00bdab.service
         Slice: user-1000.slice
     Owner UID: 1000 (me)
       Storage: /var/lib/systemd/coredump/core.fsnotifier.1000.1b5eee26510f4e8aba9479b8720a5ea2.91315.1793905800000000.zst (present)
  Size on Disk: 1.1M	
       Message: Process 91315 (fsnotifier) of user 1000 dumped core.
                
                Module fsnotifier without build-id.
                Stack trace of thread 91315:
                #0  0x00005f35717879dc rm_watch (fsnotifier + 0x39dc)
                #1  0x00005f3571786bbe unregister_roots (fsnotifier + 0x2bbe)
                #2  0x00005f35717864bc main (fsnotifier + 0x24bc)
                #3  0x00007ac6a5c2b391 __libc_start_call_main (libc.so.6 + 0x2b391)
                #4  0x00007ac6a5c2b4a8 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b4a8)
                #5  0x00005f3571786545 _start (fsnotifier + 0x2545)
                ELF object binary architecture: AMD x86-64

```

### Steps to reproduce

1. start IntelliJ 
2. open a project

### Minimal reproducer

```nix

```

### Expected behaviour

No crash.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

My clanker (opencode/Nemotron 3.5 Super VL) suggests this is a null pointer dereference.
Its fix
```
s/^( *)node->next->prev = node->prev;[[:space:]]*$/\1if (node->next != NULL) {\n\1  node->next->prev = node->prev;\n\1}'
```
in `inotify.c` seems work, I don't see any new crashes of this kind after postPatching the source code and `nixos-rebuild switch`.

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 7.2.14-zen1, NixOS, 26.11 (Zokor), 26.11pre1106360.0bb2eedc20e4`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.34.9`
- channels(root): `"nixos, nixpkgs-stable-26.05"`
- nixpkgs: `/nix/store/l72bg4jqvh66gf1xljgnnr7sndar86i1-nixos/nixos`



### Notify maintainers

Unmaintained, but the Jetbrains Team might be interested:
@gytis-ivaskevicius @tymscar @leona-ya @theCapypara @jamesward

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
GitHub: https://github.com/NixOS/nixpkgs/issues/583770
