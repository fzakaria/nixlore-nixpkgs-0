From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.narwhals: fix build
Date: Tue, 19 May 2026 14:40:43 +0000
Message-ID: <521951.rc3267178826@nixpkgs.nixlore.dev>
In-Reply-To: <521951.patch.196fb797f1ef@nixpkgs.nixlore.dev>
References: <521951@nixpkgs.nixlore.dev> <521951.patch.196fb797f1ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521951#discussion_r3267178826
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/narwhals/default.nix b/pkgs/development/python-modules/narwhals/default.nix
> @@ -32,6 +33,24 @@ buildPythonPackage rec {
> [...]
>    };
>  
> +  patches = [
> +    (fetchpatch2 {
> +      name = "filter-dask-deprecationwarning.patch";
> +      url = "https://github.com/narwhals-dev/narwhals/commit/07a1e9fac569b9110733a4ccd50b459df3de19a7.patch?full_index=1";
> +      hash = "sha256-tgz0b08P36CENOYFBILbicHhdB4BytXgFQk3nIxpw0A=";
> +    })

Could you please use https://github.com/narwhals-dev/narwhals/commit/254655af21872e8127f7fee9a9afbfb279f1eda2 here with `includes = ["pyproject.toml"]` as the commit you picked is part of a PR and not the tree so GitHub could garbage collect it at any time.
