From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: add meta.identifier.cpeParts to a batch of packages
Date: Sat, 31 Jan 2026 12:09:31 +0000
Message-ID: <484003.rc2749486862@nixpkgs.nixlore.dev>
In-Reply-To: <484003.patch.196b38531751@nixpkgs.nixlore.dev>
References: <484003@nixpkgs.nixlore.dev> <484003.patch.196b38531751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484003#discussion_r2749486862
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
> @@ -171,5 +171,6 @@ stdenv.mkDerivation (finalAttrs: {
>      license = lib.licenses.zlib;
>      platforms = lib.platforms.all;
>      pkgConfigModules = [ "zlib" ];
> +    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "gnu" finalAttrs.version;

Doesn't seem right, should be


```suggestion
    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "zlib" finalAttrs.version;
```

See https://nvd.nist.gov/products/cpe/search/results?namingFormat=2.3&keyword=cpe%3A2.3%3Aa%3A*%3Azlib
