From: "paulfariello" <paulfariello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?rebuild-ng:_can=E2=80=99t_rebuild_with_--target-host_on_MacOS?=
Date: Wed, 03 Sep 2025 19:15:53 +0000
Message-ID: <439945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439945
X-GitHub-Login: paulfariello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Can’t rebuild with --target-host on a aarch64 Mac with target-host being x86_64.
Local rebuild works fine on mac.

### Steps to reproduce

- Create a flake.
- Run nix rebuild with target-host: `nix run nixpkgs#nixos-rebuild -- --target-host root@redacted switch --flake .#redacted`

### Expected behaviour

nix rebuild should work

### Screenshots

_No response_

### Relevant log output

```console
$ nix run nixpkgs#nixos-rebuild -- --target-host root@redacted switch --flake .#redacted
warning: Git tree '/Users/redacted/workspace/nix-nas' is dirty
/nix/store/kqamw8dxrbx05v0yv72ksnby6k5fy78q-nixos-rebuild-ng-0.0.0/bin/.nixos-rebuild-wrapped: /nix/store/kqamw8dxrbx05v0yv72ksnby6k5fy78q-nixos-rebuild-ng-0.0.0/bin/nixos-rebuild: line 3: syntax error near unexpected token `lambda'
/nix/store/kqamw8dxrbx05v0yv72ksnby6k5fy78q-nixos-rebuild-ng-0.0.0/bin/.nixos-rebuild-wrapped: /nix/store/kqamw8dxrbx05v0yv72ksnby6k5fy78q-nixos-rebuild-ng-0.0.0/bin/nixos-rebuild: line 3: `import sys;import site;import functools;sys.argv[0] = '/nix/store/kqamw8dxrbx05v0yv72ksnby6k5fy78q-nixos-rebuild-ng-0.0.0/bin/nixos-rebuild';functools.reduce(lambda k, p: site.addsitedir(p, k), ['/nix/store/kqamw8dxrbx05v0yv72ksnby6k5fy78q-nixos-rebuild-ng-0.0.0/lib/python3.13/site-packages'], site._init_pathinfo());'
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/rjalp6436cq18zfsl4jkdblik114y6c4-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@thiagokokada 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/439945
