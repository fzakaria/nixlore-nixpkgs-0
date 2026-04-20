From: "nwf" <nwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nanopb: fails to find its own python module
Date: Mon, 20 Apr 2026 01:55:35 +0000
Message-ID: <511619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511619
X-GitHub-Login: nwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

`nanopb` installs itself into a few different store paths (a python module, a `generator`, a `generator-out`, a `runtime`, and a root path) resulting in something the build system simply could not possibly have anticipated.

Upstream uses `cmake` and [a wrapper script](https://github.com/nanopb/nanopb/blob/master/extra/script_wrappers/nanopb_generator.py.in) to attempt to map from what it knows about the installation and where things actually are (`__file__`) to plausible directories, but it doesn't work with the nixpkgs packaging.  The generated `nanopb_generator.py` ends up installed, by copying, into two store locations:

- `/nix/store/459n8yarl5a1ymkn0xg72mp1ssrp8l3r-nanopb-generator-out-0.4.9.1/bin/nanopb_generator.py`

- `/nix/store/z365ywlj0wx3cc9fmby4hgmr54q62dbx-nanopb-generator-0.4.9.1/bin/nanopb_generator.py`

The first of these works if directly invoked, but alas it is the 2nd that ends up being pointed to by the chain of symlinks starting at `/run/current-system/sw/bin/nanopb_generator.py`.

One possible fix is to symlink, rather than copy, this generated file from the `generator-out` store path to the `generator` store path, thus:
```@diff
diff --git a/pkgs/by-name/na/nanopb/generator.nix b/pkgs/by-name/na/nanopb/generator.nix
index a79fd6fc2654..3233783d83ed 100644
--- a/pkgs/by-name/na/nanopb/generator.nix
+++ b/pkgs/by-name/na/nanopb/generator.nix
@@ -23,6 +23,6 @@ stdenvNoCC.mkDerivation {
     cp ${generator-out}/bin/protoc-gen-nanopb $out/bin/
     cp ${generator-out}/bin/nanopb_generator $out/bin/
     wrapPythonPrograms
-    cp ${generator-out}/bin/nanopb_generator.py $out/bin/
+    ln -s ${generator-out}/bin/nanopb_generator.py $out/bin/
   '';
 }
```
### Steps to reproduce

Install `nanopb` and run `nanopb_generator`.  You will be rewarded with:
```
Traceback (most recent call last):
  File "/run/current-system/sw/bin/nanopb_generator.py", line 22, in <module>
    from nanopb.generator.nanopb_generator import main_cli, main_plugin
ModuleNotFoundError: No module named 'nanopb'
```
### Expected behaviour

`nanopb_generator` should be able to find its dependencies, especially given that they're packaged with it!

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

It is challenging to use overlays to patch this because the `nanopb` derivation uses `let`-bound derivations for its subordinate packages and does not expose a way to override these values.

### System metadata

this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/sgz04vy3x5cvg9kqq9vlm93qi1n2pb6k-stdenv-linux
copying path '/nix/store/sgz04vy3x5cvg9kqq9vlm93qi1n2pb6k-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.81, NixOS, 25.11 (Xantusia), 25.11.9418.c7f47036d3df`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/nq2kprkhs57f9fn31rwmkwmssrr941z9-nixos-25.11/nixos`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/511619
