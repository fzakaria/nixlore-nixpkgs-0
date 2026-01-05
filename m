From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] superscs: fix build with gcc 15
Date: Mon, 05 Jan 2026 10:25:33 +0000
Message-ID: <477003.rc2661009851@nixpkgs.nixlore.dev>
In-Reply-To: <477003.patch.8edaedac0de6@nixpkgs.nixlore.dev>
References: <477003@nixpkgs.nixlore.dev> <477003.patch.8edaedac0de6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477003#discussion_r2661009851
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/superscs/package.nix b/pkgs/by-name/su/superscs/package.nix
> @@ -19,7 +19,11 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-Qu7RM6Ew4hEmoIXO0utDDVmjmNX3yt3FxWZXCQ/Xjp4=";
>    };
>  
> -  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +  postPatch = ''
> +    substituteInPlace include/unit_test_util.h \
> +      --replace-fail "typedef int bool;" ""

Needs a `stdenv.cc.isGNU`
