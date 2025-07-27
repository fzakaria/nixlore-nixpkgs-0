From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbootxyz-efi: 2.0.82 -> 2.0.87; modernize
Date: Sun, 27 Jul 2025 18:52:26 +0000
Message-ID: <428898.rc2234098849@nixpkgs.nixlore.dev>
In-Reply-To: <428898.patch.ffc901364b48@nixpkgs.nixlore.dev>
References: <428898@nixpkgs.nixlore.dev> <428898.patch.ffc901364b48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428898#discussion_r2234098849
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netbootxyz-efi/package.nix b/pkgs/by-name/ne/netbootxyz-efi/package.nix
> @@ -1,23 +1,35 @@
> [...]
>  }:
>  
>  let
>    pname = "netboot.xyz-efi";
> -  version = "2.0.82";
>  in
> -fetchurl {
> +stdenv.mkDerivation (finalAttrs: rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
We only want to use either to avoid confusion
