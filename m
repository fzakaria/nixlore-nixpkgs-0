From: "ecofighter" <ecofighter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsStatic.opaline
Date: Tue, 23 Dec 2025 22:02:15 +0000
Message-ID: <473684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473684
X-GitHub-Login: ecofighter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`nix-build -A pkgsStatic.opaline '<nixpkgs>'`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
> Running phase: unpackPhase
       > unpacking source archive /nix/store/lq5zx8lcqcxd839gjsrdg8ngqbfgkz20-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > build flags: SHELL=/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash
       > ocamlbuild -use-ocamlfind opaline.native
       > /bin/sh: tput: not found
       > + ocamlfind ocamlopt -c -package unix,opam-file-format -o opaline.cmx opaline.ml
       > sh: as: not found
       > File "opaline.ml", line 1:
       > Error: I/O error: as  -o 'opaline.o' '/build/camlasm312fb1.s'
       > Command exited with code 2.
       > Compilation unsuccessful after building 4 targets (0 cached) in 00:00:00.
       > make: *** [Makefile:13: opaline.native] Error 10
```
### Additional context

Build success in my environment with this:
```nix
          pkgs = import inputs.nixpkgs {
            inherit system;
            overlays = [
              (final: prev: {
                opaline = prev.opaline.overrideAttrs (oldAttrs: {
                  nativeBuildInputs = [
                    prev.ocamlPackages.ocaml
                    prev.ocamlPackages.findlib
                    prev.ocamlPackages.ocamlbuild
                  ];
                });
              })
            ];
          };
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 26.05 (Yarara), 26.05.20251221.a653104`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/1ny7brxnqbx6xilj7mjdlinzpb5a1s3i-source`

### Notify maintainers

@vbgl

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/473684
