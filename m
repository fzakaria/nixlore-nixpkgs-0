From: "sollniss" <sollniss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cosmic-settings-daemon
Date: Wed, 25 Mar 2026 16:10:41 +0000
Message-ID: <503421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503421
X-GitHub-Login: sollniss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

After a flake update the error below started appearing. cosmic-settings-daemon did not get updated since my last flake update so I'm not sure what could be causing this.

This is my config building just fine:
https://github.com/sollniss/nix-config/commit/3d79d1fe889975386ac4b213b513fc21fdeadee2

Using the following `flake.lock` produces the build error (latest unstable as of writing this):
```json
{
  "nodes": {
    "catppuccin": {
      "inputs": {
        "nixpkgs": [
          "nixpkgs"
        ]
      },
      "locked": {
        "lastModified": 1774098279,
        "narHash": "sha256-OoQRoQmwCuBBXObi82F6C+eYV1lYCt5Va5k/VckJ6vo=",
        "owner": "catppuccin",
        "repo": "nix",
        "rev": "cb374516af3ccc3aa0c6ef518292bf4ae417a60e",
        "type": "github"
      },
      "original": {
        "owner": "catppuccin",
        "repo": "nix",
        "type": "github"
      }
    },
    "flake-compat": {
      "flake": false,
      "locked": {
        "lastModified": 1767039857,
        "narHash": "sha256-vNpUSpF5Nuw8xvDLj2KCwwksIbjua2LZCqhV1LNRDns=",
        "owner": "edolstra",
        "repo": "flake-compat",
        "rev": "5edf11c44bc78a0d334f6334cdaf7d60d732daab",
        "type": "github"
      },
      "original": {
        "owner": "edolstra",
        "repo": "flake-compat",
        "type": "github"
      }
    },
    "home-manager": {
      "inputs": {
        "nixpkgs": [
          "nixpkgs"
        ]
      },
      "locked": {
        "lastModified": 1774379316,
        "narHash": "sha256-0nGNxWDUH2Hzlj/R3Zf4FEK6fsFNB/dvewuboSRZqiI=",
        "owner": "nix-community",
        "repo": "home-manager",
        "rev": "1eb0549a1ab3fe3f5acf86668249be15fa0e64f7",
        "type": "github"
      },
      "original": {
        "owner": "nix-community",
        "repo": "home-manager",
        "type": "github"
      }
    },
    "nixos-wsl": {
      "inputs": {
        "flake-compat": "flake-compat",
        "nixpkgs": [
          "nixpkgs"
        ]
      },
      "locked": {
        "lastModified": 1773882647,
        "narHash": "sha256-VzcOcE0LLpEnyoxLuMuptZ9ZWCkSBn99bTgEQoz5Viw=",
        "owner": "nix-community",
        "repo": "NixOS-WSL",
        "rev": "fd0eae98d1ecee31024271f8d64676250a386ee7",
        "type": "github"
      },
      "original": {
        "owner": "nix-community",
        "ref": "main",
        "repo": "NixOS-WSL",
        "type": "github"
      }
    },
    "nixpkgs": {
      "locked": {
        "lastModified": 1774106199,
        "narHash": "sha256-US5Tda2sKmjrg2lNHQL3jRQ6p96cgfWh3J1QBliQ8Ws=",
        "owner": "nixos",
        "repo": "nixpkgs",
        "rev": "6c9a78c09ff4d6c21d0319114873508a6ec01655",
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
        "catppuccin": "catppuccin",
        "home-manager": "home-manager",
        "nixos-wsl": "nixos-wsl",
        "nixpkgs": "nixpkgs"
      }
    }
  },
  "root": "root",
  "version": 7
}

```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/324213727/nixlog/2

### Relevant log output

```console
error: Cannot build '/nix/store/anljrdxq4kgcrr6qk08y5pyajc4h63hp-cosmic-settings-daemon-1.0.8.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/g6n9fbyk2yggnilnq8dllv75wmyb4npi-cosmic-settings-daemon-1.0.8
       Last 17 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/kqw0j2nr3pmgjzy6kg836wi1bniscm0q-source
       > source root is source
       > Executing cargoSetupPostUnpackHook
       > Finished cargoSetupPostUnpackHook
       > Running phase: patchPhase
       > Executing cargoSetupPostPatchHook
       > Validating consistency between /build/source/Cargo.lock and /build/cosmic-settings-daemon-1.0.8-vendor/Cargo.lock
       > Finished cargoSetupPostPatchHook
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > Executing cargoBuildHook
       > cargoBuildHook flags: -j 12 --target x86_64-unknown-linux-gnu --offline --profile release
       > warning: /build/source/Cargo.toml: unused manifest key: dependencies.cosmic-theme.export
       > error: source `original-source-git-7` defines source https://github.com/pop-os/dbus-settings-bindings, but that source is already defined by `original-source-git-5`
       > note: Sources are not allowed to be defined multiple times.
       For full logs, run:
         nix log /nix/store/anljrdxq4kgcrr6qk08y5pyajc4h63hp-cosmic-settings-daemon-1.0.8.drv
error: Cannot build '/nix/store/hygwc1h5z9ii2df0y3vp2fpgh6l5swj3-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/45ss05w59iav7ysxhpa09sd5f6krjfqy-system-path
error: Cannot build '/nix/store/70bm6qmmcg5wbwdqp0p2z3amcg5dl09q-nixos-system-nixos-26.05.20260321.6c9a78c.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/lq5igmxfykwf1n4rxwsrv01s067cyrxd-nixos-system-nixos-26.05.20260321.6c9a78c
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.18, NixOS, 26.05 (Yarara), 26.05.20260317.cda4854`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/l6swpsz0772pwm719pq1bhl576jrrs30-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/503421
