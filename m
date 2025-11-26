From: "Boosted-Bonobo" <Boosted-Bonobo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: go: build with 1.25 no longer static for aarch64-linux
Date: Wed, 26 Nov 2025 15:09:53 +0000
Message-ID: <465283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465283
X-GitHub-Login: Boosted-Bonobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Followup to https://github.com/NixOS/nixpkgs/issues/456953

### Steps to reproduce

```nix
nix-build --extra-experimental-features 'nix-command flakes'
```

flake.nix:
```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/cfc52a405c6e85462364651a8f11e28ae8065c91";
    flake-utils.url = "github:numtide/flake-utils/11707dc2f618dd54ca8739b309ec4fc024de578b";
  };

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        targetSystem = "aarch64-linux";

        pkgs = import nixpkgs {
          inherit system;
          crossSystem = {
            config = targetSystem;
          };
        };
        buildGo =
          {
            pname,
            src,
            version ? "1",
            vendorHash ? null,
          }:
          pkgs.buildGoModule {
            inherit
              pname
              src
              version
              vendorHash
              ;
            env.CGO_ENABLED = "0";
            ldflags = [ "-s" ];
          };

        myProgram = buildGo {
          pname = "myProgram";
          src = ./program;
        };
      in
      {
        packages = {
          inherit myProgram;
          default = pkgs.symlinkJoin {
            name = "executable";
            paths = [ myProgram ];
          };
        };
      }
    );
}
```


flake.lock:
```nix
{
  "nodes": {
    "flake-utils": {
      "inputs": {
        "systems": "systems"
      },
      "locked": {
        "lastModified": 1731533236,
        "narHash": "sha256-l0KFg5HjrsfsO/JpG+r7fRrqm12kzFHyUHqHCVpMMbI=",
        "owner": "numtide",
        "repo": "flake-utils",
        "rev": "11707dc2f618dd54ca8739b309ec4fc024de578b",
        "type": "github"
      },
      "original": {
        "owner": "numtide",
        "repo": "flake-utils",
        "rev": "11707dc2f618dd54ca8739b309ec4fc024de578b",
        "type": "github"
      }
    },
    "nixpkgs": {
      "locked": {
        "lastModified": 1766471942,
        "narHash": "sha256-Wv+xrUNXgtxAXAMZE3EDzzeRgN1MEw+PnKr8zDozeLU=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "cfc52a405c6e85462364651a8f11e28ae8065c91",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "cfc52a405c6e85462364651a8f11e28ae8065c91",
        "type": "github"
      }
    },
    "root": {
      "inputs": {
        "flake-utils": "flake-utils",
        "nixpkgs": "nixpkgs"
      }
    },
    "systems": {
      "locked": {
        "lastModified": 1681028828,
        "narHash": "sha256-Vy1rq5AaRuLzOxct8nz4T6wlgyUR7zLU309k9mBC768=",
        "owner": "nix-systems",
        "repo": "default",
        "rev": "da67096a3b9bf56a91d16901293e51ba5b49a27e",
        "type": "github"
      },
      "original": {
        "owner": "nix-systems",
        "repo": "default",
        "type": "github"
      }
    }
  },
  "root": "root",
  "version": 7
}
```

### Expected behaviour

ELF 64-bit LSB executable, ARM aarch64, version 1 (SYSV), statically linked, stripped

### Screenshots

_No response_

### Relevant log output

```console
ELF 64-bit LSB executable, ARM aarch64, version 1 (SYSV), dynamically linked, interpreter /nix/store/i155h3afszq4r61zabb84mhvl067psly-glibc-aarch64-linux-2.40-66/lib/ld-linux-aarch64.so.1, for GNU/Linux 3.10.0, stripped


ELF 64-bit LSB executable, x86-64, version 1 (SYSV), statically linked, stripped
```

### Additional context

Doing the same, but building it for x86_64-linux gets the desired result.

flake.nix:
```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/cfc52a405c6e85462364651a8f11e28ae8065c91";
    flake-utils.url = "github:numtide/flake-utils/11707dc2f618dd54ca8739b309ec4fc024de578b";
  };

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs { inherit system; };
        buildGo =
          {
            pname,
            src,
            version ? "1",
            vendorHash ? null,
          }:
          pkgs.buildGoModule {
            inherit
              pname
              src
              version
              vendorHash
              ;
            env.CGO_ENABLED = "0";
            ldflags = [ "-s" ];
          };

        myProgram = buildGo {
          pname = "myProgram";
          src = ./program;
        };
      in
      {
        packages = {
          inherit myProgram;
          default = pkgs.symlinkJoin {
            name = "executable";
            paths = [ myProgram ];
          };
        };
      }
    );
}
```

### System metadata

x86-64-linux

### Notify maintainers
Taken from the [nixpkgs-ci](https://github.com/NixOS/nixpkgs/pull/467201) requests

@Mic92 @kalbasit @katexochen @mfrw @qbit @zowoq 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/465283
