From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: add meta.identifier.cpeParts to a batch of packages
Date: Sat, 31 Jan 2026 11:47:44 +0000
Message-ID: <484003.rc2749446165@nixpkgs.nixlore.dev>
In-Reply-To: <484003.patch.196b38531751@nixpkgs.nixlore.dev>
References: <484003@nixpkgs.nixlore.dev> <484003.patch.196b38531751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484003#discussion_r2749446165
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/curlMinimal/package.nix b/pkgs/by-name/cu/curlMinimal/package.nix
> @@ -290,5 +290,6 @@ stdenv.mkDerivation (finalAttrs: {
>      broken = stdenv.hostPlatform.isStatic && (brotliSupport || gssSupport);
>      pkgConfigModules = [ "libcurl" ];
>      mainProgram = "curl";
> +    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "curl" finalAttrs.version;

This appears to be incorrect, it should be


```suggestion
    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "haxx" finalAttrs.version;
```

See https://nvd.nist.gov/products/cpe/search/results?namingFormat=2.3&orderBy=2.3&keyword=cpe%3A2.3%3Aa%3Ahaxx%3Acurl&status=FINAL
