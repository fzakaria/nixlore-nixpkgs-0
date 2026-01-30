From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pypy3Packages.matplotlib: fix failing dependencies
Date: Fri, 30 Jan 2026 12:43:53 +0000
Message-ID: <481375.rc2746106954@nixpkgs.nixlore.dev>
In-Reply-To: <481375.rc2729677164@nixpkgs.nixlore.dev>
References: <481375@nixpkgs.nixlore.dev> <481375.rc2729677164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481375#discussion_r2746106954
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
> @@ -93,18 +93,23 @@ buildPythonPackage rec {
> [...]
> -    substituteInPlace src/_c_internal_utils.cpp \
> -      --replace-fail libX11.so.6 ${libX11}/lib/libX11.so.6 \
> -      --replace-fail libwayland-client.so.0 ${wayland}/lib/libwayland-client.so.0
> -  '';
> +  postPatch =
> +    lib.optionalString isPyPy ''
> +      substituteInPlace tools/generate_matplotlibrc.py \
> +        --replace-fail "/usr/bin/env python3" "/usr/bin/env pypy3"

I've built all dependencies up to matplotlib and none had that issue 😅 but I try to keep that in mind in case it happens more often.
