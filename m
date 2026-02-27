From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argagg: fix build error
Date: Fri, 27 Feb 2026 04:53:07 +0000
Message-ID: <492998.rc2862509736@nixpkgs.nixlore.dev>
In-Reply-To: <492998.patch.8bf76f37f732@nixpkgs.nixlore.dev>
References: <492998@nixpkgs.nixlore.dev> <492998.patch.8bf76f37f732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492998#discussion_r2862509736
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argagg/package.nix b/pkgs/by-name/ar/argagg/package.nix
> @@ -25,6 +25,9 @@ stdenv.mkDerivation (finalAttrs: {
>        --replace-fail "cmake_minimum_required( VERSION 2.8 )" "cmake_minimum_required(VERSION 3.10)"
>    '';
>  
> +  # fixes: error: 'sprintf' is deprecated: This function is provided for compatibility reasons only.
> +  NIX_CFLAGS_COMPILE = lib.optional stdenv.isDarwin "-Wno-error=deprecated-declarations";

```suggestion
  NIX_CFLAGS_COMPILE = lib.optional stdenv.cc.isClang "-Wno-error=deprecated-declarations";
```
