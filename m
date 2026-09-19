From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: comfyui: torch-bin cannot be substituted, so CUDA means building torch from source
Date: Sat, 19 Sep 2026 17:28:16 +0000
Message-ID: <553299.c5743920462@nixpkgs.nixlore.dev>
In-Reply-To: <553299@nixpkgs.nixlore.dev>
References: <553299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553299#issuecomment-5743920462
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies, you are correct the change is a noop for rocm systems. In building a reproduction I found my local issue stems from some shenanigans in system overlays.

  Reproduction attempt for reference:
```nix
# pkgs/by-name/co/comfyui-plugin/package.nix
{
  python3Packages,
  stdenvNoCC,
}:

stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "comfyui-plugin";
  version = "unstable";

  buildInputs = [
    python3Packages.torch
  ];
})
```
```bash
λ › NIXPKGS_ALLOW_UNFREE=1 nix-build . -A pkgs.pkgsCuda.comfyui -A pkgs.pkgsCuda.comfyui-plugin --dry-run 2>&1 | grep '\-torch-\|comfyui'
  -> /nix/store/cil26ll55vjsnhf1qv9h8hjdghvcralp-python3.14-torch-2.13.0.drv
  -> /nix/store/45p9pgak3lbmkq5f9in26187fk386762-python3.14-torch-2.13.0.drv
  /nix/store/ds45rjvz73v5k3gi3nj3b64bmn7p5s5m-comfyui-plugin-unstable.drv
  /nix/store/wg21ha6n6h2f398gh06qycv1ribhsn9p-comfyui-0.34.1.drv
```
Confirming rocm avoids the issue:
```
λ › nix-build . -A pkgs.pkgsRocm.comfyui -A pkgs.pkgsRocm.comfyui-plugin --dry-run 2>&1 | grep '\-torch-\|comfyui'
  /nix/store/2kx2yrcyz2gmh3v4gfn5lanvqmjg04yv-python3.14-torch-2.13.0.drv
  /nix/store/ghl4i1c18blw7nvnrqqr06pi0zgagdp3-comfyui-plugin-unstable.drv
  /nix/store/hw2x7hdpay06j75q0q5mw1av0yn5ilm7-comfyui-0.34.1.drv
```
