From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] macaulay2: various cleanups
Date: Tue, 29 Sep 2026 19:12:44 +0000
Message-ID: <568020.rc4137332566@nixpkgs.nixlore.dev>
In-Reply-To: <568020.patch.ff1bb8b978b0@nixpkgs.nixlore.dev>
References: <568020@nixpkgs.nixlore.dev> <568020.patch.ff1bb8b978b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568020#discussion_r4137332566
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macaulay2/package.nix b/pkgs/by-name/ma/macaulay2/package.nix
> @@ -152,10 +151,10 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    substituteInPlace configure.ac \
> -      --replace-fail "[\$gfan_version], [ge], [0.8]" "[\$gfan_version], [ge], [0.6]"
> -    substituteInPlace Macaulay2/packages/gfanInterface.m2 \
> -      --replace-fail 'MinimumVersion => ("0.8"' 'MinimumVersion => ("0.6"'
> +    # remove editor stuff from Makefiles
> +    substituteInPlace Macaulay2/Makefile.in \
> +      --replace-fail "all-in-editors" "" \
> +      --replace-fail "editors" "" \

```suggestion
      --replace-fail "editors" ""
```
