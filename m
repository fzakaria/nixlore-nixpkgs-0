From: "Warbo" <Warbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: red: metadata says BSD licence, but building fetches non-free Rebol 2 binary
Date: Wed, 10 Dec 2025 00:24:39 +0000
Message-ID: <469448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469448
X-GitHub-Login: Warbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

`pkgs/by-name/re/red/package.nix` provides the Red programming language, setting its `meta.license` to `licenses.bsd3`. Hence Red can be built on systems without "allow unfree" enabled.

However, Red is currently implemented in Rebol 2, and the build fetches a pre-built interpreter from `http://www.rebol.com/downloads/v278/rebol-core-278-4-2.tar.gz`. Rebol 2 is not FOSS, e.g. it has no available source, and the EULA link on http://rebol.com/download-core.html says "You cannot modify the software or the license" (note that Rebol 3 is released under the Apache license, but Rebol 2 and Rebol 3 are different languages/systems). I feel like that Rebol 2 implementation shouldn't be fetched on systems which don't have "allow unfree" or similar.

### Steps to reproduce

Force Red to be built (e.g. using `.overrideAttrs` to alter its env vars and cause a cache miss), using `allowUnfree = false`:
```
nix-build -E '(import <nixpkgs> { config = { allowUnfree = false; }; }).red.overrideAttrs { foo = "bar"; }'
```
This will cause the Rebol 2 interpreter to be fetched, as a `.tar.gz` in the Nix store. The `configurePhase` of Red will unpack that into its build directory.

### Expected behaviour

Build refuses to fetch/run the Rebol 2 interpreter, with the standard message about non-free software.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.59, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/p9wjaaggr17lpr7yiqcgqmwcmhgsy780-NixOS-nixpkgs-b40ca3074463ec424cc75c8d856dc37db12886f8-unpacked/NixOS-nixpkgs`

### Notify maintainers

@uralbash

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
GitHub: https://github.com/NixOS/nixpkgs/issues/469448
