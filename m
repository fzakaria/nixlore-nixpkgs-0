From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zsh: `whence -S` resolve `/run/current-system` as a symlink to `/nix`
Date: Thu, 29 Oct 2026 12:41:29 +0000
Message-ID: <580497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580497
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

`whence -S <command>` would replace the `/run/current-system` part with `/nix` for any command found in the `/run/current-system/sw/bin` of `$PATH`.

### Steps to reproduce
```sh
$ zsh -c 'whence -S ls'
/run/current-system/sw/bin/ls -> /nix/sw/bin/ls
```
### Minimal reproducer
```sh
nix run github:NixOS/nixpkgs/6fcc160353f63555b560f25588925133c8f61f2a#zsh -- -c 'whence -S ls'
```
### Expected behaviour

Like `-s` resolves to the final symlink:
```sh
$ zsh -c 'whence -s ls'
/run/current-system/sw/bin/ls -> /nix/store/aqjl8hrqvabv82wd41ivv1w787wxys7k-coreutils-full-9.11/bin/coreutils
```
the output of `-S` should be the chain of symlink:
```
/run/current-system/sw/bin/ls -> /nix/store/aqjl8hrqvabv82wd41ivv1w787wxys7k-coreutils-full-9.11/bin/ls -> /nix/store/aqjl8hrqvabv82wd41ivv1w787wxys7k-coreutils-full-9.11/bin/coreutils
```
### Screenshots

_No response_

### Relevant log output

_No response_

### Additional context

https://manned.org/man/zshbuiltins#:~:text=%2DS,-As
> whence [ -vcwfpamsS ] [ -x num ] name ...
> [...]
> `-S` As `-s`, but if the pathname had to be resolved by following multiple symlinks, the intermediate steps are printed, too. The symlink resolved at each step might be anywhere in the path.

Related zsh source:
https://github.com/zsh-users/zsh/blob/a0faf6fa0cd7edce88ab764e06af6161e79e076e/Src/builtin.c#L4014
https://github.com/zsh-users/zsh/blob/a0faf6fa0cd7edce88ab764e06af6161e79e076e/Src/builtin.c#L4048
https://github.com/zsh-users/zsh/blob/f3176d8164de40aaa5e6f262b17ba8d901517a80/Src/utils.c#L986
https://github.com/zsh-users/zsh/blob/f3176d8164de40aaa5e6f262b17ba8d901517a80/Src/utils.c#L870

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.9-cachyos-lto, NixOS, 26.05 (Yarara), 26.05.19800101.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.23.1) 2.35.2`
 - nixpkgs: `/nix/store/k1vyrhach56zhxf4835z5whii9mdr485-source`

### Notify maintainers

@pSub @Artturin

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
GitHub: https://github.com/NixOS/nixpkgs/issues/580497
