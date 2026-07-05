From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11: 580.142 -> 580.173.02 (backport to release-26.05)
Date: Sun, 05 Jul 2026 18:57:51 +0000
Message-ID: <538400.c4887229859@nixpkgs.nixlore.dev>
In-Reply-To: <538400@nixpkgs.nixlore.dev>
References: <538400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538400#issuecomment-4887229859
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It may build, but today I noticed `Failed to initialize NVML: Driver/library version mismatch` after a flake update;

```bash
nvidia-smi
#> Failed to initialize NVML: Driver/library version mismatch
#> NVML library version: 580.173
```

`/nix/store/ifpab9hxqmk2biwy594da8ipxzsp3y4s-source/pkgs/os-specific/linux/nvidia-x11/default.nix` (snip)
```nix
  # LTSB supported until Aug 2028
  legacy_580 = generic {
    version = "580.173.02";
    sha256_64bit = "sha256-jY65AB4FqaimY9PV0wT+tk7yhE7hhczf2VJ4aCD0bhs=";
    sha256_aarch64 = "sha256-1lvVYIfvTXjwSoCNp4g8NaWQHF/TfpXRUKdgLrqXqoA=";
    openSha256 = "sha256-lhloZdf6XbaAFTZBF1DxE0Nv9VC6obY8UPf0VyfVepE=";
    settingsSha256 = "sha256-dfdu/3tnwHUfP7WoeQFNOMalMlpmUWjeMDIOnu+yi8E=";
    persistencedSha256 = "sha256-j8YM1w231X+JIP3c3TpUNurEBumEu1stVjzFGWu1JXE=";
  };
```

`/etc/nixos/hardware/nvidia-580.nix` (snip)
```nix
  ## https://github.com/NixOS/nixpkgs/issues/503740
  boot.extraModulePackages = [
    config.boot.kernelPackages.nvidiaPackages.legacy_580
  ];
  hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.legacy_580;
```

`/etc/nixos/flake.lock` (snip)
```json
    "nixpkgs": {
      "locked": {
        "lastModified": 1767892417,
        "narHash": "sha256-8bW3q88CEg2u4hSP66Vf4lpbLonHz7hqDNBMcCY7E9U=",
        "rev": "3497aa5c9457a9d88d71fa93a4a8368816fbeeba",
        "type": "tarball",
        "url": "https://releases.nixos.org/nixos/unstable/nixos-26.05pre924538.3497aa5c9457/nixexprs.tar.xz"
      },
      "original": {
        "type": "tarball",
        "url": "https://channels.nixos.org/nixos-unstable/nixexprs.tar.xz"
      }
    },
```

... am I being un-smart, or are there additional things needed?
