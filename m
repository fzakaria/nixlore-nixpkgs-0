From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.subliminal: fix build, python3Packages.knowit: init at 0.5.11
Date: Wed, 27 Aug 2025 03:51:20 +0000
Message-ID: <437373.rc2302768795@nixpkgs.nixlore.dev>
In-Reply-To: <437373.patch.4c77cd417035@nixpkgs.nixlore.dev>
References: <437373@nixpkgs.nixlore.dev> <437373.patch.4c77cd417035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437373#discussion_r2302768795
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/subliminal/default.nix b/pkgs/development/python-modules/subliminal/default.nix
> @@ -43,31 +50,40 @@ buildPythonPackage rec {
>      hash = "sha256-eAXzD6diep28wCZjWLOZpOX1bnakEldhs2LX5CPu5OI=";
>    };
>  
> -  build-system = [ setuptools ];
> +  build-system = [
> +    hatchling
> +    hatch-vcs
> +    setuptools

Do you actually need setuptools? The manifest doesn't mention it anywhere: https://github.com/Diaoul/subliminal/blob/adb749609977f57f9f1590f060dc1b1f695dcfd0/pyproject.toml#L2-L4
