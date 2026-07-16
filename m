From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.snuggs: migrate to pyproject
Date: Thu, 16 Jul 2026 08:33:28 +0000
Message-ID: <538797.rc3593854164@nixpkgs.nixlore.dev>
In-Reply-To: <538797.patch.862c515c13e6@nixpkgs.nixlore.dev>
References: <538797@nixpkgs.nixlore.dev> <538797.patch.862c515c13e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538797#discussion_r3593854164
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snuggs/default.nix b/pkgs/development/python-modules/snuggs/default.nix
> @@ -32,7 +35,7 @@ buildPythonPackage rec {
>      })
>    ];
>  
> -  propagatedBuildInputs = [
> +  dependencies = [
>      click

Could you drop `click` while converting this list to `dependencies`? Upstream declares only `numpy` and `pyparsing`, and `snuggs` does not import `click`. The package also builds successfully with both cleanups applied, with 36 passed and 1 xpassed.
