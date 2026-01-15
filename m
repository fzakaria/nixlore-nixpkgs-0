From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.geojson: fix build for python3.14
Date: Thu, 15 Jan 2026 12:16:55 +0000
Message-ID: <480336.rc2694158835@nixpkgs.nixlore.dev>
In-Reply-To: <480336.patch.cd70bc8fdd3d@nixpkgs.nixlore.dev>
References: <480336@nixpkgs.nixlore.dev> <480336.patch.cd70bc8fdd3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480336#discussion_r2694158835
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geojson/default.nix b/pkgs/development/python-modules/geojson/default.nix
> @@ -18,6 +19,14 @@ buildPythonPackage rec {
>      hash = "sha256-0p8FW9alcWCSdi66wanS/F9IgO714WIRQIXvg3f9op8=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "allow-install-python314";
> +      url = "https://github.com/jazzband/geojson/pull/240.patch";

As contents of a not-yet-merged PR might still change, isn't it better to use the commit-specific URL https://github.com/jazzband/geojson/commit/2584c0de5651bd694499449f9da5321b15597270.patch ?
