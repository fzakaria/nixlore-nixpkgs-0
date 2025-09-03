From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.rocm-core: fix find_package(rocm-core)
Date: Wed, 03 Sep 2025 18:12:59 +0000
Message-ID: <438685.rc2319812843@nixpkgs.nixlore.dev>
In-Reply-To: <438685.rc2313713747@nixpkgs.nixlore.dev>
References: <438685@nixpkgs.nixlore.dev> <438685.rc2313713747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438685#discussion_r2319812843
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/rocm-core/default.nix b/pkgs/development/rocm-modules/6/rocm-core/default.nix
> @@ -18,23 +26,56 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  };
>    cmakeFlags = [
>      "-DROCM_LIBPATCH_VERSION=${finalAttrs.env.ROCM_LIBPATCH_VERSION}"
>      "-DROCM_VERSION=${finalAttrs.version}"
>      "-DBUILD_ID=${finalAttrs.env.BUILD_ID}"
> +    "-DCMAKE_INSTALL_LIBDIR=lib"
> +    "-DCMAKE_INSTALL_INCLUDEDIR=include"
> +    "-DCMAKE_INSTALL_BINDIR=bin"

I can look at applying a `rocm-modules/` wide fix for these separately - there are a lot :sweat_smile:
