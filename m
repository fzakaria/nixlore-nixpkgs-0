From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.rocm-core: fix find_package(rocm-core)
Date: Mon, 01 Sep 2025 11:37:11 +0000
Message-ID: <438685.rc2313713747@nixpkgs.nixlore.dev>
In-Reply-To: <438685.patch.61e2c0c58048@nixpkgs.nixlore.dev>
References: <438685@nixpkgs.nixlore.dev> <438685.patch.61e2c0c58048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438685#discussion_r2313713747
X-GitHub-Login: GaetanLepage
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

Ideally, those should use `lib.cmakeFeature`, but this is out of scope for this commit.
