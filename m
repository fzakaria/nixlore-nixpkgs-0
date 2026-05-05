From: "nic11" <nic11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unrar-wrapper: flag -v is not supported, and upstream is abandoned
Date: Tue, 05 May 2026 13:08:19 +0000
Message-ID: <516858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516858
X-GitHub-Login: nic11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

`unrar vt -v /path/to.rar` exits with code 2:
```
$ unrar vt -v /path/to.rar
usage: unrar_wrapper [-h] [-o {+,-,r}] [-p PASSWORD] {l,lt,lta,lb,t,v,vt,vta,vb,x} archive [rest ...]
unrar_wrapper: error: unrecognized arguments: -v
```
Moreover:
1. at glance, the output of `unrar vt /path/to.rar` seems significantly different in formatting compared to the original `unrar`
2. the upstream's last activity was in 2018, 8 years ago: https://github.com/openSUSE/unrar_wrapper/commits/master/

### Steps to reproduce

1. `nix shell nixpkgs#unrar-wrapper`
2. Open an archive, for example: `QT_LOGGING_RULES="ark.*.debug=true" ark /path/to.rar` to see the executed command

### Expected behaviour

1. `-v` works, output is compatible to that of the original `unrar`
2. The archive successfully opens in Ark, extraction works

### Screenshots

https://github.com/user-attachments/assets/e31b5fbb-ce6f-43bc-9254-c9299867b1fe

### Relevant log output
```console
QT_LOGGING_RULES="ark.*.debug=true" ark /path/to.rar
...
ark.kerfuffle: Executing "/nix/store/jwjkxs9jcmvhg4m337rqkijg3mx13b26-unrar-wrapper-1.0.0/bin/unrar" QList("vt", "-v", "/path/to.rar") within directory "/home/user"

$ /nix/store/jwjkxs9jcmvhg4m337rqkijg3mx13b26-unrar-wrapper-1.0.0/bin/unrar vt -v /path/to.rar
usage: unrar_wrapper [-h] [-o {+,-,r}] [-p PASSWORD] {l,lt,lta,lb,t,v,vt,vta,vb,x} archive [rest ...]
unrar_wrapper: error: unrecognized arguments: -v
```
### Additional context

I believe that the best possible action here would be to remove unrar-wrapper from nixpkgs altogether.

In the original PR where this package was added, there was some [discussion](https://github.com/NixOS/nixpkgs/pull/145229#pullrequestreview-801881881) about whether or not it can be a drop-in replacement for the unfree unrar). I don't believe that to be the case: not only the `-v` switch is not supported, the output format looks significantly different. The upstream only appeared back in 2018, [was active for a couple of months](https://github.com/openSUSE/unrar_wrapper/commits/master/) and then was effectively abandoned, so it doesn't seem reasonable to expect this getting fixed.

On the other hand, the existence of this package might lead to some confusion, see https://github.com/NixOS/nixpkgs/issues/311240#issuecomment-4378920276 and https://github.com/openSUSE/unrar_wrapper/issues/7.

I simply don't see any reason to prefer this package over `unar` (which this package wraps), `unrar-free` (which is independent implementation [has some recent activity](https://gitlab.com/bgermann/unrar-free/-/commits/master?ref_type=HEADS)), or some other alternative.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.12-zen1, NixOS, 26.05 (Yarara), 26.05.20260430.15f4ee4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - nixpkgs: `/nix/store/wjfxdzblindbl9sp2hbwhi4iyh5jh348-source`

### Notify maintainers

@Artturin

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
GitHub: https://github.com/NixOS/nixpkgs/issues/516858
