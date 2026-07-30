From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] collada-dom: 2.5.3 -> 2.5.4, clean, doCheck, fix for gcc16
Date: Thu, 30 Jul 2026 23:10:55 +0000
Message-ID: <547434.rc3686875030@nixpkgs.nixlore.dev>
In-Reply-To: <547434.patch.5ea859f95cbe@nixpkgs.nixlore.dev>
References: <547434@nixpkgs.nixlore.dev> <547434.patch.5ea859f95cbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547434#discussion_r3686875030
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/collada-dom/package.nix b/pkgs/by-name/co/collada-dom/package.nix
> @@ -20,22 +25,35 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    pcre-cpp
>      readline
> +    uriparser
> +    zlib
> +  ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "OPT_COMPILE_TESTS" finalAttrs.doCheck)

Thanks for using `cmakeBool`.
