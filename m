From: "torgeirsh" <torgeirsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockerTools: buildLayeredImage fails due to missing $stdenv
Date: Fri, 24 Oct 2025 13:20:58 +0000
Message-ID: <455236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455236
X-GitHub-Login: torgeirsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

$ nix-build -E '(import <nixos-unstable> {}).dockerTools.buildLayeredImage { name="test"; }'
these 4 derivations will be built:
  /nix/store/6095j0b3gqcbbk3q0vv18ib5l322cjp7-layers.json.drv
  /nix/store/0jcn11g7f8ln5wkw761q9vxw786dc6q8-test-conf.json.drv
  /nix/store/ln7sf6c1bj5bwabr3nwkx6y9sl5l6hjl-stream-test.drv
  /nix/store/g1w626i6m0rr53qy60680vbw208n5ys3-test.tar.gz.drv
building '/nix/store/6095j0b3gqcbbk3q0vv18ib5l322cjp7-layers.json.drv'...
/nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh: line 2: /setup: No such file or directory
error: builder for '/nix/store/6095j0b3gqcbbk3q0vv18ib5l322cjp7-layers.json.drv' failed with exit code 1;
       last 1 log lines:
       > /nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh: line 2: /setup: No such file or directory
       For full logs, run 'nix log /nix/store/6095j0b3gqcbbk3q0vv18ib5l322cjp7-layers.json.drv'.
error: 1 dependencies of derivation '/nix/store/0jcn11g7f8ln5wkw761q9vxw786dc6q8-test-conf.json.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ln7sf6c1bj5bwabr3nwkx6y9sl5l6hjl-stream-test.drv' failed to build
error: 1 dependencies of derivation '/nix/store/g1w626i6m0rr53qy60680vbw208n5ys3-test.tar.gz.drv' failed to build
$ nix --extra-experimental-features nix-command log /nix/store/6095j0b3gqcbbk3q0vv18ib5l322cjp7-layers.json.drv
/nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh: line 2: /setup: No such file or directory
$ cat /nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh
if [ -e "$NIX_ATTRS_SH_FILE" ]; then . "$NIX_ATTRS_SH_FILE"; fi
source "$stdenv/setup"
source "$1"

I guess this means $stdenv is missing?

### Steps to reproduce

$ nix --version
nix (Nix) 2.32.1
$ nix-instantiate --eval '<nixos-unstable>' -A lib.version
"25.11pre882227.01f116e4df6a"
$ nix-build -E '(import <nixos-unstable> {}).dockerTools.buildLayeredImage { name="test"; }'

### Expected behaviour

It should build, as it does with nixos-25.05.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.0-34-generic, Ubuntu, 25.04 (Plucky Puffin), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.1`
 - channels(torgeir): `"nixos-24.11-24.11, nixos-25.05-25.05"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/plr5fk3vmbsrig1qr8m2d24b4c049ar7-nixpkgs/nixpkgs`

I don't know why nixos-unstable isn't listed by nix-info.
$ nix-channel --list
nixos-24.11 https://nixos.org/channels/nixos-24.11
nixos-25.05 https://nixos.org/channels/nixos-25.05
nixos-unstable https://nixos.org/channels/nixos-unstable

### Notify maintainers

I couldn't find a list of maintainers, so I'm copying some from other dockerTools issues: @Mic92 @terlar @pineapplehunter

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
GitHub: https://github.com/NixOS/nixpkgs/issues/455236
