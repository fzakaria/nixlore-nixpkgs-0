From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjpeg: fix CVE-2026-6192
Date: Mon, 12 Oct 2026 11:06:30 +0000
Message-ID: <571874.rc4247308490@nixpkgs.nixlore.dev>
In-Reply-To: <571874.patch.4c0c1a10445d@nixpkgs.nixlore.dev>
References: <571874@nixpkgs.nixlore.dev> <571874.patch.4c0c1a10445d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571874#discussion_r4247308490
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openjpeg/package.nix b/pkgs/by-name/op/openjpeg/package.nix
> @@ -49,6 +49,14 @@ stdenv.mkDerivation rec {
>      hash = "sha256-HSXGdpHUbwlYy5a+zKpcLo2d+b507Qf5nsaMghVBlZ8=";
>    };
>  
> +  patches = [
> +    (fetchpatch2 {
> +      name = "CVE-2026-6192.patch";
> +      url = "https://patch-diff.githubusercontent.com/raw/uclouvain/openjpeg/pull/1621.patch";

Please either use `fetchpatch` or `?full_index=1` in the URL. Not using full index with fetchpatch2 has reproducibility issues.
