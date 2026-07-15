From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.stopit: fix build
Date: Wed, 15 Jul 2026 13:41:37 +0000
Message-ID: <541858.rc3587744176@nixpkgs.nixlore.dev>
In-Reply-To: <541858.patch.132f3c43c3d0@nixpkgs.nixlore.dev>
References: <541858@nixpkgs.nixlore.dev> <541858.patch.132f3c43c3d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541858#discussion_r3587744176
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stopit/default.nix b/pkgs/development/python-modules/stopit/default.nix
> @@ -6,29 +6,36 @@
> [...]
> -  propagatedBuildInputs = [
> +  build-system = [
>      setuptools # for pkg_resources
>    ];
>  
> +  patches = [
> +    # https://github.com/glenfant/stopit/pull/34
> +    ./import_lib.patch

Can we fetchpatch2 the https://github.com/glenfant/stopit/pull/34.diff ?
