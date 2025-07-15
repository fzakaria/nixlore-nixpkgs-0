From: "acuteaura" <acuteaura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitversion: build is defective
Date: Tue, 15 Jul 2025 08:24:20 +0000
Message-ID: <425327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425327
X-GitHub-Login: acuteaura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

gitversion 6.3.0 segfaults immediately after reading `.git/config` in any git repo. This reproduces on the systeminfo below, as well as a fresh Fedora VM (using `nix run`).

The only other packaged version, 5.12.0, works fine.

Upstream considers this is a nix problem: https://github.com/GitTools/GitVersion/issues/4621

### Steps to reproduce

`nix run nixpkgs/a4c13cf55933cb1f2a237a7147f4020f32fefd29#gitversion` in any git repo.

### Expected behaviour

gitversion doesn't segfault

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

strace:
```
stat("/home/aurelia/Projects/<snip>/.git/config", {st_mode=S_IFREG|0644, st_size=280, ...}) = 0
stat("/home/aurelia/Projects/<snip>/.git/config", {st_mode=S_IFREG|0644, st_size=280, ...}) = 0
openat(AT_FDCWD, "/home/aurelia/Projects/<snip>/.git/config", O_RDONLY|O_CLOEXEC) = 114
read(114, "[core]\n\trepositoryformatversion "..., 280) = 280
close(114)                              = 0
--- SIGSEGV {si_signo=SIGSEGV, si_code=SEGV_MAPERR, si_addr=NULL} ---
rt_sigprocmask(SIG_UNBLOCK, [RT_2], NULL, 8) = 0
rt_sigprocmask(SIG_UNBLOCK, [SEGV], NULL, 8) = 0
rt_sigprocmask(SIG_BLOCK, [RT_2], NULL, 8) = 0
unlink("/tmp/clr-debug-pipe-302840-4665747-in") = 0
unlink("/tmp/clr-debug-pipe-302840-4665747-out") = 0
unlink("/tmp/dotnet-diagnostic-302840-4665747-socket") = 0
rt_sigaction(SIGSEGV, {sa_handler=SIG_DFL, sa_mask=[], sa_flags=SA_RESTORER, sa_restorer=0x7f39a32499c0}, NULL, 8) = 0
rt_sigreturn({mask=[]})                 = 2598453
--- SIGSEGV {si_signo=SIGSEGV, si_code=SEGV_MAPERR, si_addr=NULL} ---
+++ killed by SIGSEGV (core dumped) +++
fish: Job 1, 'strace /etc/profiles/per-user/a…' terminated by signal SIGSEGV (Address boundary error)
```
### System metadata

fetching path input 'path:/nix/store/bgl6ldj5ihbwcq8p42z3a0qzgqafgk2b-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.5, NixOS, 25.11 (Xantusia), 25.11.20250708.9807714`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/aurelia/.config/nix/nix.conf:/nix/store/qlnlx7nn63b3l6y5xaxf2dfmdbfn9kci-plasma-workspace-6.4.2/etc/xdg/nix/nix.conf:/nix/store/6rc730i0vb7b6jyqyhrksb6hjh4mxs6p-kglobalacceld-6.4.2/etc/xdg/nix/nix.conf:/nix/store/y0x9wnjf2cqfkjd24ddmnk294nxxv4df-baloo-6.15.0/etc/xdg/nix/nix.conf:/home/aurelia/.config/kdedefaults/nix/nix.conf:/nix/store/qlnlx7nn63b3l6y5xaxf2dfmdbfn9kci-plasma-workspace-6.4.2/etc/xdg/nix/nix.conf:/nix/store/6rc730i0vb7b6jyqyhrksb6hjh4mxs6p-kglobalacceld-6.4.2/etc/xdg/nix/nix.conf:/nix/store/y0x9wnjf2cqfkjd24ddmnk294nxxv4df-baloo-6.15.0/etc/xdg/nix/nix.conf:/home/aurelia/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/aurelia/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/aurelia/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/aurelia/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/aurelia/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/3j073h93daccd3sk5nvm241sdpnd1aqz-lix-2.91.3/share`
 - nixpkgs: `/nix/store/bgl6ldj5ihbwcq8p42z3a0qzgqafgk2b-source`

### Notify maintainers

@acesyde
cc @wolfgangwalther (merged last update; did it work for you?)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/425327
