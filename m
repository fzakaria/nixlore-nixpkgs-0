From: "krishnans2006" <krishnans2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python313Packages.torchWithRocm / rocmPackages.miopen: ROCm training fails with MIOpen SQLite schema mismatch ("table config has no column named mode")
Date: Tue, 31 Mar 2026 05:43:11 +0000
Message-ID: <498893.c4160067837@nixpkgs.nixlore.dev>
In-Reply-To: <498893@nixpkgs.nixlore.dev>
References: <498893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498893#issuecomment-4160067837
X-GitHub-Login: krishnans2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I'm having the same issue with a slightly different setup (RX 6600 XT). I'm using `torchvision.models.resnet18`, and a simple call to `model.forward()` causes this error. I think resolving Eli's error will probably resolve mine, but figured I'd comment anyways.

Out of curiosity, is there some sort of override I can apply to temporarily fix this error? Reading the upstream issue seems to suggest not, but figured I'd ask. Alternatively, is there a known-working nixpkgs rev for torchWithRocm? Since building each revision takes hours, I thought I would ask before trying a bunch on my own.

Thanks!

`configuration.nix`:
```nix
hardware.amdgpu.opencl.enable = true;
environment.variables = {
  HSA_OVERRIDE_GFX_VERSION = "10.3.0";  # AMD RX 6600 XT (RDNA 2)
  HSA_ENABLE_SDMA = "0";
};
```

`flake.nix`:
```nix
{
  description = "A Nix-flake-based Python development environment";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs =
    { self, ... }@inputs:

    let
      supportedSystems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];
      forEachSupportedSystem =
        f:
        inputs.nixpkgs.lib.genAttrs supportedSystems (
          system:
          f {
            pkgs = import inputs.nixpkgs { inherit system; };
          }
        );
    in
    {
      devShells = forEachSupportedSystem (
        { pkgs }:
        {
          default = pkgs.mkShellNoCC {
            venvDir = ".venv";

            packages = with pkgs.python314.pkgs; [
              # Nix
              venvShellHook
              pip

              # Actual dependencies
              numpy
              tqdm

              # PyTorch (ROCm)
              torchWithRocm
              torchvision
            ];
          };
        }
      );
    };
}
```
