From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.stac-validator: fix pyproject name
Date: Tue, 17 Nov 2026 16:23:13 +0000
Message-ID: <547349.rc4602460853@nixpkgs.nixlore.dev>
In-Reply-To: <547349.patch.63d365c462a0@nixpkgs.nixlore.dev>
References: <547349@nixpkgs.nixlore.dev> <547349.patch.63d365c462a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547349#discussion_r4602460853
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stac-validator/default.nix b/pkgs/development/python-modules/stac-validator/default.nix
> @@ -25,6 +25,11 @@ buildPythonPackage rec {
>      hash = "sha256-JrLpny4PDXvjKN1iQ0uxcTuPgNTykZzv7RdQDoMLQT4=";
>    };
>  
> +  postPatch = ''

Reflecting my comment, I think we should instead move it completely to `stac-valid` (directory name and pname), maybe with an alias for backward compatibilities. In this case, we don't need this `substituteInPlace`
