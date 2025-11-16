From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: patchShebangs: fails with "chmod: [script]: new permissions are [...], not [...]"
Date: Sun, 16 Nov 2025 16:56:24 +0000
Message-ID: <462298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462298
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

`patchShebangs` invokes `chmod -w` to return a file to read-only mode if it temporarily made it writable to do its work.

`chmod -w` will produce e.g. this error message and exit nonzero:
```
chmod: ./x.sh: new permissions are r-xrwxr-x, not r-xr-xr-x
```
if (I'm guessing) there are still write permissions on the target file after the chmod, which there will be if those bits are not in the umask. Quoting from `man chmod`:

> [...] If none of these are given, the effect is as if (a) were given, but bits that are set in the umask are not affected

I encountered this "in the wild" by manually invoking `patchShebangs` in a .nix file I was writing.

### Steps to reproduce

Building this `default.nix` with `nix-build` on `nixos-unstable` reproduces the issue for me:
```
{ nixpkgs ? <nixpkgs> }:

let
  pkgs = import nixpkgs {};
in
pkgs.stdenvNoCC.mkDerivation {
  name = "patch-shebangs-bug";
  src = ./.;
  buildPhase = ''
    cat > 777.sh <<EOF
    #!/usr/bin/env bash
    :
    EOF
    cp 777.sh 555.sh
    chmod 777 777.sh
    chmod 555 555.sh
    patchShebangs 555.sh 777.sh
  '';
  installPhase = ''
    mkdir "$out"
    cp x.sh "$out"
  '';
}
```
### Expected behaviour

Build succeeds

### Screenshots

[none]

### Relevant log output
```console
$ nix-build --no-out-link .
this derivation will be built:
  /nix/store/15zv8svg1kgnlwpd2ccmjm8jn9dvr351-patch-shebangs-bug.drv
building '/nix/store/15zv8svg1kgnlwpd2ccmjm8jn9dvr351-patch-shebangs-bug.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/a616rgq1pz4ngfzliv1ayqzaaamr9ail-patch-shebangs-test
source root is patch-shebangs-test
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
patching script interpreter paths in 555.sh 777.sh
555.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
777.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash"
chmod: 777.sh: new permissions are r-xrwxrwx, not r-xr-xr-x
error: Cannot build '/nix/store/15zv8svg1kgnlwpd2ccmjm8jn9dvr351-patch-shebangs-bug.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/37mi1y5245nx6acqpy77n6ma2yl3jqx1-patch-shebangs-bug
```
### Additional context

Introduced in 2029515f40f7289793da95972bd4b81ff25053d2

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 26.05 (Yarara), 26.05.git.2fad6eac6077`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `""`
 - nixpkgs: `/etc/nixos/nixpkgs`

### Notify maintainers

I don't know how to identify maintainers for setup hooks but I guess I'll ping @DavHau since they wrote the chmod in the first place.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/462298
