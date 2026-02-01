From: "filipencopav" <filipencopav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: onnxruntime: can't link "onnxruntime_providers_dnnl" from flake devShell
Date: Sun, 01 Feb 2026 18:10:55 +0000
Message-ID: <485984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485984
X-GitHub-Login: filipencopav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I have a devshell flake with onnxruntime and oneDNN packages needed to build [this thing](https://github.com/bytedeco/javacpp-presets/tree/master/onnxruntime) (devShell + `mvn install`). It compiles the c++ successfully, but then at the end shows just one linking error:
```
/nix/store/...-binutils-2.44/bin/ld: cannot find -lonnxruntime_providers_dnnl: No such file or directory
```

I don't know, maybe there's an option to have it available, but a search through package.nix doesn't yield anything similar, neither searching for "dnnl", nor for "oneDNN". What should I do?

XYproblem: in general, I am building this because in [this issue](https://github.com/bytedeco/javacpp-presets/issues/1715#issuecomment-3505031407) the user mentioned that "building locally" gets them a working version and, for me, the version in the maven repos currently is broken (segfaults). So I'm trying to build it locally and install to my local maven repo so that I can finally use another library that depends on it in my project. Another user suggested using an older version of the javacpp preset, however that doesn't work for me because the library I'm using that depends on the preset expects a newer version (basically, sadly, the library depends on only snapshots and no stable releases of the java preset library). So I hope this path that I'm taking is a correct way to solve the problem.

### Steps to reproduce

1. Use flake provided below
2. Use flake.lock
3. Clone `javacpp-presets` repo (commit `03e9e0173d98e8de906060a2e773364277648866`)
4. Put the flake in the onnxruntime directory (optionally add maven to the `packages` if you don't have it locally).
5. `git add flake.nix`, `nix develop .`
6. `mvn install`, wait, at the end you see the linker error

```nix
# flake.nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  };

  outputs = {nixpkgs, ...}: let
    lib = nixpkgs.lib;
    forAllSystems = lib.genAttrs lib.systems.flakeExposed;
  in {
    devShells = forAllSystems (system: let
      pkgs = import nixpkgs {
        inherit system;
        config.allowUnfree = true;
      };
    in{
      default = pkgs.mkShell {
        packages = [
          pkgs.python3
          pkgs.clang
          pkgs.cmake
          pkgs.onnxruntime
          pkgs.oneDNN
        ];
        shellHook = ''
          export CC="${pkgs.clang}/bin/clang"
          export CXX="${pkgs.clang}/bin/clang++"
        '';
      };
    });
  };
}
```

flake.lock:
```json
{
  "nodes": {
    "nixpkgs": {
      "locked": {
        "lastModified": 1768305791,
        "narHash": "sha256-AIdl6WAn9aymeaH/NvBj0H9qM+XuAuYbGMZaP0zcXAQ=",
        "owner": "nixos",
        "repo": "nixpkgs",
        "rev": "1412caf7bf9e660f2f962917c14b1ea1c3bc695e",
        "type": "github"
      },
      "original": {
        "owner": "nixos",
        "ref": "nixos-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "root": {
      "inputs": {
        "nixpkgs": "nixpkgs"
      }
    }
  },
  "root": "root",
  "version": 7
}
```

### Expected behaviour

Either the library is built-in and should be found by the linker, or an override attr should be added to enable its creation/generation.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.67, NixOS, 26.05 (Yarara), 26.05.20260126.bfc1b8a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/12azrzlywd7jmsg1q9n4dpqqgb33p2wl-source`

### Notify maintainers

@puffnfresh @ck3d 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/485984
