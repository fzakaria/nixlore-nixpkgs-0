From: "spotdemo4" <spotdemo4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: llvmPackages.compiler-rt: fails to evaluate for MinGW hosts since python3 was added to buildInputs
Date: Fri, 30 Oct 2026 10:26:52 +0000
Message-ID: <580910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580910
X-GitHub-Login: spotdemo4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Since 1ab2a3ff79f2031c9dcabb961ce2c0b72380d194 ("llvmPackages.compiler-rt: fix python script shebangs", #564731), `compiler-rt` has `python3` in `buildInputs` for every host platform without `useLLVM`. For a MinGW host this is Python built for Windows, which `cpython/default.nix` marks broken for every version except 3.11, so `compiler-rt` for MinGW no longer evaluates.

The MinGW clang wrapper propagates that `compiler-rt` (`extraPackages = [ targetLlvmPackages.compiler-rt ]`), so anything that uses clang targeting Windows fails to evaluate too. In my case this was `rustPlatform.bindgenHook` in a Rust package cross-compiled with `pkgsCross.mingwW64`.

The Python is only there so `patchShebangs` gives compiler-rt's helper scripts (the sanitizer symbolizers and so on) a host interpreter, which doesn't matter on Windows. #574706 already excluded Darwin static builds from it for a similar evaluation failure.

### Steps to reproduce

1. `nix eval --raw github:NixOS/nixpkgs/7c3a468b1ac989191686206ab67a4a207ee739fc#pkgsCross.mingwW64.buildPackages.clang.drvPath`

The same happens with `pkgsCross.ucrt64`, and on e62746b0b472753ef019baceab6f1e2e52014980 (the current `nixpkgs-unstable`).

### Minimal reproducer

```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/7c3a468b1ac989191686206ab67a4a207ee739fc";

  outputs =
    { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      packages.${system}.default = pkgs.pkgsCross.mingwW64.buildPackages.clang;
    };
}
```

`nix eval .#default.drvPath`

### Expected behaviour

The MinGW clang wrapper and `compiler-rt` evaluate, as they did before 1ab2a3ff79f2031c9dcabb961ce2c0b72380d194.

Leaving Python out for Windows hosts, alongside the Darwin static exclusion, fixes it:

```diff
   buildInputs =
     lib.optionals
-      (!stdenv.hostPlatform.useLLVM && !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isStatic))
+      (
+        !stdenv.hostPlatform.useLLVM
+        && !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isStatic)
+        && !stdenv.hostPlatform.isWindows
+      )
       [
         python3 # FIXME: infinite recursion for pkgsLLVM
       ]
```

With this on 7c3a468b1ac989191686206ab67a4a207ee739fc, `pkgsCross.mingwW64.buildPackages.clang` and `pkgsCross.ucrt64.buildPackages.clang` evaluate, and `llvmPackages.compiler-rt` on x86_64-linux keeps the same derivation. I've only checked evaluation, not built the MinGW `compiler-rt`.

### Relevant log output

```console
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:38:12:
           37|
           38|   strict = drvFunc drvAttrs;
             |            ^
           39|

       … while evaluating derivation 'x86_64-w64-mingw32-clang-wrapper-21.1.8'
         whose name attribute is located at «github:nixos/nixpkgs/7c3a468»/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'depsTargetTargetPropagated' of derivation 'x86_64-w64-mingw32-clang-wrapper-21.1.8'
         at «github:nixos/nixpkgs/7c3a468»/pkgs/stdenv/generic/make-derivation.nix:730:11:
          729|           propagatedBuildInputs = propagatedHostTargetOutputs;
          730|           depsTargetTargetPropagated = propagatedTargetTargetOutputs;
             |           ^
          731|

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Refusing to evaluate package 'python3-3.14.8' in /nix/store/mslf7y2z4mppvby5bagf9ywhmzgv0r9a-source/pkgs/development/interpreters/python/cpython/default.nix:862 because it has problems:
       - broken: This package is broken.
```

### Additional context

I used Claude Code (Claude Opus 5.5) to track down the cause, test the fix and draft this report, and reviewed it myself before submitting.

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 7.3.0, NixOS, 26.11 (Zokor), 26.11.20261027.31ecbac`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Determinate Nix 3.24.1) 2.35.3`
- nixpkgs: `/nix/store/sxb2ijsbdhi8s1lvc6ph692nm84vms3y-source`

### Notify maintainers

@NixOS/llvm @SFrijters

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/580910
