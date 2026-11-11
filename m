From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/comfyui: add a writable Python path for custom-node dependencies
Date: Wed, 11 Nov 2026 01:17:43 +0000
Message-ID: <586039.c6784095461@nixpkgs.nixlore.dev>
In-Reply-To: <586039@nixpkgs.nixlore.dev>
References: <586039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/586039#issuecomment-6784095461
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report. Clarifications:

`extraPackages` is not limited to nixpkgs packages. Its type is `functionTo (listOf package)`, and `lib.types.package` accepts any derivation (`isDerivation x || isStorePath x`). GitHub and PyPI dependencies can therefore be packaged simply and passed in directly:

```nix
  services.comfyui.extraPackages = ps: [
    ps.comfyui-manager
    (ps.buildPythonPackage {
      pname = "some-node-dep";
      version = "1.2.3";
      src = pkgs.fetchFromGitHub {
        owner = "...";
        repo = "...";
        rev = "v1.2.3";
        hash = "sha256-...";
      };
      # or: src = pkgs.fetchPypi { pname = "..."; version = "..."; hash = "sha256-..."; };
      propagatedBuildInputs = with ps; [ numpy ];
    })
  ];
```

`nix-init` can scaffold such an expression from a PyPI or GitHub URL. So "not in nixpkgs" and "git dependency" are handled by the standard NixOS route: package it, then declare it.

If you don't want to package by hand, you can reuse Python packages that other flakes have already packaged and pass them into `extraPackages`. For example, `nixified-ai/flake` provides an overlay that adds its own `python3Packages` (segment-anything, facexlib, gfpgan, basicsr, sageattention, ...), so with that overlay applied you can write `extraPackages = ps: [ ps.segment-anything ];`. `utensils/comfyui-nix` likewise prebuilds the Python dependencies of the custom nodes it bundles. Therefore, I recommend managing custom-node dependencies declaratively.
