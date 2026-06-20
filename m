From: "25pwn" <25pwn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.jax: 0.10.0 -> 0.10.2
Date: Sat, 20 Jun 2026 09:40:54 +0000
Message-ID: <527987.c4757197801@nixpkgs.nixlore.dev>
In-Reply-To: <527987@nixpkgs.nixlore.dev>
References: <527987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527987#issuecomment-4757197801
X-GitHub-Login: 25pwn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`etils` should also be updated, also with an upstream patch to make it compatible with newer jax. Here's the override I've been using. If you give me access i can add a fix myself.

```nix
{
  lib,
  etils,
  fetchFromGitHub,
  fetchpatch,
  # fiddle,
  torch,
  optree,
  tensorflow-datasets,
  pydantic,

  ffmpeg,
}:
etils.overridePythonAttrs (
  final: prev: {
    version = "1.14.0";
    src = fetchFromGitHub {
      owner = "google";
      repo = "etils";
      tag = "v${final.version}";
      hash = "sha256-gjWA+y1dXihmOBzCxfgUZJLvtSHzpRLQIhNxzk+y11M=";
    };

    patches = [
      (fetchpatch {
        url = "https://github.com/google/etils/commit/de6d7b24cece82cd49ccf1d8a5558001dcf01830.patch";
        hash = "sha256-DBGYuIbuzB0GM3QVcBG/IoMfYOZvI8W+3zf5dHiGDIo=";
      })
    ];

    postPatch = ''
      # unused import, `fiddle` has not been added yet
      substituteInPlace etils/epy/text_utils_test.py \
        --replace-fail "import fiddle as fdl" ""
    '';

    doCheck = true;
    nativeCheckInputs = lib.unique (
      (prev.nativeCheckInputs or [ ])
      ++ [
        # fiddle
        torch
        optree
        tensorflow-datasets
        pydantic

        ffmpeg
      ]
    );
    disabledTests = lib.unique (
      (prev.disabledTests or [ ])
      ++ [
        # attempts to access network
        "test_public_access"
      ]
    );
  }
)
```

edit: the `checkPhase`-related overrides should probably be dropped, they require some more invasive patches that don't belong in nixpkgs. This is the hack I'm using in my overlay for reference.

```nix
  etils = final.callPackage ./etils.nix {
    inherit (prev) etils;
    # `tensorflow-datasets.dependencies` includes `etils`
    # therefore `tensorflow-datasets` in `etils.nativeCheckInputs` results in infinite recursion
    tensorflow-datasets =
      (prev.python.override {
        packageOverrides = _self: super: {
          etils = prev.etils;
          tensorflow-datasets = super.tensorflow-datasets.overridePythonAttrs (_: {
            doCheck = false;
            nativeCheckInputs = [ ];
            disabledTests = [ ];
            disabledTestPaths = [ ];
            pythonImportsCheck = [ ];
          });
        };
      }).pkgs.tensorflow-datasets;
  };
```
