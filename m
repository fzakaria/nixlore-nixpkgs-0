From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] or-tools: fix python installation in sandbox
Date: Sat, 24 Jan 2026 21:56:22 +0000
Message-ID: <483150.rc2724647058@nixpkgs.nixlore.dev>
In-Reply-To: <483150@nixpkgs.nixlore.dev>
References: <483150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483150#discussion_r2724647058
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/or-tools/pybind11-2.13.6.nix b/pkgs/by-name/or/or-tools/pybind11-2.13.6.nix
> @@ -53,72 +55,24 @@ buildPythonPackage rec {
> [...]
> -    fi
> -  '';
> -
>    cmakeFlags = [
>      "-DBoost_INCLUDE_DIR=${lib.getDev boost}/include"
>      "-DCATCH_INCLUDE_DIR=${lib.getDev catch2}/include/catch2"
>      "-DEIGEN3_INCLUDE_DIR=${lib.getDev eigen}/include/eigen3"
> +    "-DBUILD_TESTING=OFF"

Nit: use `cmakeFeature` and `cmakeBool`.
