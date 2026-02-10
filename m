From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmtk: fix build with cmake 4
Date: Tue, 10 Feb 2026 23:28:38 +0000
Message-ID: <488619.rc2790765229@nixpkgs.nixlore.dev>
In-Reply-To: <488619.patch.be21f1f1b3c1@nixpkgs.nixlore.dev>
References: <488619@nixpkgs.nixlore.dev> <488619.patch.be21f1f1b3c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488619#discussion_r2790765229
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmtk/package.nix b/pkgs/by-name/cm/cmtk/package.nix
> @@ -38,6 +46,11 @@ stdenv.mkDerivation (finalAttrs: {
> 
>    cmakeFlags = [
>      (lib.cmakeFeature "CMAKE_CXX_STANDARD" "14")
> +    # Upstream is abandoned (last release 2016) and uses cmake features
> +    # removed in cmake 4 (EXPORT_LIBRARY_DEPENDENCIES, cmake_minimum_required < 3.5).
> +    # Use CMAKE_POLICY_VERSION_MINIMUM to maintain compatibility.
> +    # https://github.com/NixOS/nixpkgs/issues/445447
> +    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5")

As stated from the tracking issues, we should set `3.10` to have more room for the future
