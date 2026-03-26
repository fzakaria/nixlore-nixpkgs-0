From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llrCUDA: init at 4.0.0
Date: Thu, 26 Mar 2026 22:50:11 +0000
Message-ID: <491184.rc2998094207@nixpkgs.nixlore.dev>
In-Reply-To: <491184.patch.888db0f1bcff@nixpkgs.nixlore.dev>
References: <491184@nixpkgs.nixlore.dev> <491184.patch.888db0f1bcff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491184#discussion_r2998094207
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llrCUDA/package.nix b/pkgs/by-name/ll/llrCUDA/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  lib,
> +  stdenv,
> +  gmp,
> +  autoAddDriverRunpath,
> +  cudaPackages,
> +  autoPatchelfHook,
> +}:
> +stdenv.mkDerivation (finalAttrs: {

```suggestion
}:
let
  inherit (cudaPackages) backendStdenv;
in
backendStdenv.mkDerivation (finalAttrs: {
```
