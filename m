From: "Drew-Daniels" <Drew-Daniels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rendercv: Running `rendercv render ...` twice in a row generates an error because `__pycache__` files created have root permissions
Date: Thu, 16 Oct 2025 14:28:18 +0000
Message-ID: <452622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452622
X-GitHub-Login: Drew-Daniels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Thanks for maintaining `nixpkgs`! I recently installed `rendercv` through `home-manager` on NixOS and noticed that running `rendercv render my-yaml-resume.yaml` works the first time, but fails anytime after that, because the `__pycache__` files created by `rendercv` (as packaged in `nixpkgs`) creates cache files with `root` permissions instead of user permissions.

### Steps to reproduce

Full steps to reproduce in [`rendercv` issue #507](https://github.com/rendercv/rendercv/issues/507#issue-3512213560).

### Expected behaviour

I would expect that I could run `rendercv render <my-yaml-file>` multiple times, without getting a permissions error

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```bash
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.51, NixOS, 25.11 (Xantusia), 25.11.20251009.0b4defa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `""`
 - nixpkgs: `/nix/store/3mpwmcgcjld1jxr5r0allm3c0qkxvcfx-source`
```
### Notify maintainers

@theobori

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
GitHub: https://github.com/NixOS/nixpkgs/issues/452622
