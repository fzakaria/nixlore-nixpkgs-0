From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl_433: fix for CMake 4
Date: Thu, 16 Oct 2025 15:20:19 +0000
Message-ID: <452562.rc2436446042@nixpkgs.nixlore.dev>
In-Reply-To: <452562.patch.542bee997f32@nixpkgs.nixlore.dev>
References: <452562@nixpkgs.nixlore.dev> <452562.patch.542bee997f32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452562#discussion_r2436446042
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtl_433/package.nix b/pkgs/by-name/rt/rtl_433/package.nix
> @@ -33,6 +33,10 @@ stdenv.mkDerivation rec {
>  
>    doCheck = true;
>  
> +  patches = [
> +    ./cmake.patch

Please use `substituteInPlace` with `--replace-fail` instead.
