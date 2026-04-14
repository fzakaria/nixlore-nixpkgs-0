From: "rsahwe" <rsahwe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: prefetch-npm-deps: `npmDeps` variable unset with `__structuredAttrs` set to false
Date: Tue, 14 Apr 2026 10:17:25 +0000
Message-ID: <509881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509881
X-GitHub-Login: rsahwe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

`buildNpmPackage` uses `prefetch-npm-deps` which [requires the `npmDeps` variable to be set](https://github.com/NixOS/nixpkgs/blob/d17aeaf88dea0fe37c73d33629d71cb51deafdb0/pkgs/build-support/node/prefetch-npm-deps/src/main.rs#L326). This variable is apparently unset with `__structuredAttrs` set to false.

I found this because of a `nixpkgs-vet` failure in #509659 

### Steps to reproduce

Make a new package with `buildNpmPackage` and enable `__structuredAttrs`.

Example `flake.nix`:
```nix
{
  description = "Bug repro";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs = { self, nixpkgs }: 
  let
    pkgs = import nixpkgs.outPath { system = "x86_64-linux"; };
  in
  {

    packages.x86_64-linux.test-npm-package = pkgs.buildNpmPackage {
      src = ./.;
      pname = "test_npm_package";
      version = "0.1.0";
      npmDepsHash = "sha256-62IGpLwl5DHIhukP/IltdwqmDlY1lbhwITokhBMksK8=";
      forceEmptyCache = true;

      __structuredAttrs = true;
    };

    packages.x86_64-linux.default = self.packages.x86_64-linux.test-npm-package;
  };
}
```
Along with `package.json` (and the generated lockfile):
```json
{
  "name": "test_npm_package",
  "version": "1.0.0",
  "description": "",
  "license": "ISC",
  "author": "",
  "type": "commonjs",
  "main": "index.js"
}
```
(none of the js files are actually necessary because the build fails in the configure phase of the npm package)

### Expected behaviour

Npm packages can be built even with `__structuredAttrs` set to `true`.

### Screenshots

_No response_

### Relevant log output

```console
structuredAttrs is enabled
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/lmm3cwx7zgs3hy7nxs075hj3xbmi7jil-kjpk5j83r5z66fnh1sncg335yqlmapky-source
source root is kjpk5j83r5z66fnh1sncg335yqlmapky-source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing npmConfigHook
Configuring npm
Validating consistency between /build/kjpk5j83r5z66fnh1sncg335yqlmapky-source/package-lock.json and /nix/store/4qmh3gvy8v0zqmwp2zq92xh1w6j987lj-test_npm_package-0.1.0-npm-deps/package-lock.json

thread 'main' (23) panicked at src/main.rs:326:58:
called `Option::unwrap()` on a `None` value
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.9, NixOS, 26.05 (Yarara), 26.05.20260324.46db2e0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/fvb3fhm8c193i6692v5223bxpa5w2nv7-source`

### Notify maintainers

@winterqt 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/509881
