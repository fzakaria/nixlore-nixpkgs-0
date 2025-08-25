From: "motorlearner" <motorlearner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: R: dyld[49449]: library not loaded
Date: Mon, 25 Aug 2025 20:49:27 +0000
Message-ID: <436881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436881
X-GitHub-Login: motorlearner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I am on MacOS Sequoia 15.6.1 and I am trying to enter a dev shell which provides R (flake.nix and flake.lock provided further down). This worked fine up to a few days ago. After I run
```bash
nix develop
```
i am dropped into a dev shell. If I try to start R I get:
```
dyld[49867]: Library not loaded: /nix/store/d3da9lm0fglqw6l8d9124md7rwdqlcwm-gfortran-13.3.0-lib/lib/libgfortran.5.dylib
  Referenced from: <41397F32-E2BD-3244-A926-A788C5CDF38E> /nix/store/8ixwcraqmw518n84ix5spzsfmac05jd2-R-4.4.1/lib/R/lib/libR.dylib
  Reason: tried: '/nix/store/d3da9lm0fglqw6l8d9124md7rwdqlcwm-gfortran-13.3.0-lib/lib/libgfortran.5.dylib' (duplicate LC_RPATH '/nix/store/d3da9lm0fglqw6l8d9124md7rwdqlcwm-gfortran-13.3.0-lib/lib'), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/d3da9lm0fglqw6l8d9124md7rwdqlcwm-gfortran-13.3.0-lib/lib/libgfortran.5.dylib' (no such file), '/nix/store/d3da9lm0fglqw6l8d9124md7rwdqlcwm-gfortran-13.3.0-lib/lib/libgfortran.5.dylib' (duplicate LC_RPATH '/nix/store/d3da9lm0fglqw6l8d9124md7rwdqlcwm-gfortran-13.3.0-lib/lib'), '/nix/store/8ixwcraqmw518n84ix5spzsfmac05jd2-R-4.4.1/lib/R/lib/libgfortran.5.dylib' (no such file), '/nix/store/k8h7h0y3m19iaydkfhjz32mlhr07rlgp-zulu-ca-jdk-21.0.2/zulu-21.jdk/Contents/Home/lib/server/libgfortran.5.dylib' (no such file)
Abort trap: 6
```
flake.nix
```
{
  description = "";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils, ... }@inputs:

    flake-utils.lib.eachDefaultSystem
    (system:
      
      let
        pkgs = nixpkgs.legacyPackages.${system};

        sys = builtins.attrValues {
          inherit (pkgs) R quarto;
        };

      in
        {
          devShells.default = pkgs.mkShell 
          {
            buildInputs = [ sys ];
          };
        }
    );
}
```
flake.lock
```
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
        "type": "github"
      }
    },
    "nixpkgs": {
      "locked": {
        "lastModified": 1725103162,
        "narHash": "sha256-Ym04C5+qovuQDYL/rKWSR+WESseQBbNAe5DsXNx5trY=",
        "owner": "nixos",
        "repo": "nixpkgs",
        "rev": "12228ff1752d7b7624a54e9c1af4b222b3c1073b",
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
### Steps to reproduce

1. Create `flake.nix` and `flake.lock` as above
2. Run `nix develop`
3. Run `R`

### Expected behaviour

Up to a few days ago, R would just start without problems.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

unpacking 'https://flakehub.com/f/DeterminateSystems/nixpkgs-weekly/%2A.tar.gz' into the Git cache...
these 2 paths will be fetched (0.01 MiB download, 0.10 MiB unpacked):
  /nix/store/jaq91nmv6g5smvspb579b825syavpczy-DarwinTools-1
  /nix/store/07cmv1nfzq1pwm4wkaa0l1fvv7k0r1aw-nix-info
copying path '/nix/store/jaq91nmv6g5smvspb579b825syavpczy-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/07cmv1nfzq1pwm4wkaa0l1fvv7k0r1aw-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.8.6) 2.30.2`
 - nixpkgs: `/nix/store/amab8crkp25ncy8q6qxvi9jrws3ak63d-source`

### Are you using nix-darwin?

No, I am not using nix-darwin.

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/436881
