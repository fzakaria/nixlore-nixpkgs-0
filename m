From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.orjson: fix build for riscv64
Date: Thu, 23 Oct 2025 03:07:21 +0000
Message-ID: <454437.rc2453806398@nixpkgs.nixlore.dev>
In-Reply-To: <454437.rc2450668201@nixpkgs.nixlore.dev>
References: <454437@nixpkgs.nixlore.dev> <454437.rc2450668201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454437#discussion_r2453806398
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orjson/default.nix b/pkgs/development/python-modules/orjson/default.nix
> @@ -42,6 +43,17 @@ buildPythonPackage rec {
> [...]
>    };
>  
> +  patches = [
> +    (
> +      # fix architecture checks in build.rs to fix build for riscv
> +      # can be removed after this is merged: https://github.com/ijl/orjson/pull/609
> +      fetchpatch2 {
> +        url = "https://github.com/DavHau/orjson/commit/8a6c16fd79e78aaaf1223090e673bdbe11451abc.patch";

And you need `full_index=1` for `fetchpatch2`.
