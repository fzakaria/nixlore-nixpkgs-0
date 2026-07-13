From: "naotoo1" <naotoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: iscan-gt-x770-bundle
Date: Mon, 13 Jul 2026 09:05:40 +0000
Message-ID: <541364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541364
X-GitHub-Login: naotoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Steps to reproduce

nix build github:NixOS/nixpkgs/nixos-unstable#epkowa
Or via NixOS configuration:


hardware.sane = {
  enable = true;
  extraBackends = [ pkgs.epkowa ];
};
Then sudo nixos-rebuild boot --flake .


### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Running phase: unpackPhase
unpacking source archive /nix/store/m765wih2c15kargfcnf5l0dxsvv0wk7k-iscan-gt-x770-bundle-2.30.4.x64.rpm.tar.gz
source root is iscan-gt-x770-bundle-2.30.4.x64.rpm
setting SOURCE_DATE_EPOCH to timestamp 1595416078 of file "iscan-gt-x770-bundle-2.30.4.x64.rpm/data/iscan-data-1.39.2-1.noarch.rpm"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
./usr/lib64/iscan/libesint7C.so
./usr/lib64/iscan/libesint7C.so.2
./usr/lib64/iscan/libesint7C.so.2.0.1
./usr/share/doc/iscan-plugin-gt-x770-2.1.3
./usr/share/doc/iscan-plugin-gt-x770-2.1.3/COPYING.EPSON.en.txt
./usr/share/doc/iscan-plugin-gt-x770-2.1.3/COPYING.EPSON.ja.txt
./usr/share/iscan/esfw7C.bin
936 blocks
Builder exits with code 141 (SIGPIPE). The install phase appears to complete but the process terminates with a broken pipe signal.
```

### Additional context

This cascades to break iscan-2.30.4-2, hwdb.bin, system-path, and the full NixOS system build.



### System metadata

 - system: "x86_64-linux"
 - host os: Linux 7.1.3, NixOS, 26.11 (Zokor), 26.11.20260705.d407951
 - multi-user?: yes
 - sandbox: yes
 - version: nix-env (Nix) 2.34.7
 - channels(root): "nixos-24.11"
 - nixpkgs: /nix/store/ifpab9hxqmk2biwy594da8ipxzsp3y4s-source

### Notify maintainers


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/541364
