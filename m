From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: fix
Date: Wed, 12 Aug 2026 09:57:44 +0000
Message-ID: <548582.rc3765383447@nixpkgs.nixlore.dev>
In-Reply-To: <548582.patch.d837703765d5@nixpkgs.nixlore.dev>
References: <548582@nixpkgs.nixlore.dev> <548582.patch.d837703765d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548582#discussion_r3765383447
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cython/0.nix b/pkgs/development/python-modules/cython/0.nix
> @@ -32,9 +32,9 @@ let
>      "overflow_check_longlong"
>    ];
>  in
> -buildPythonPackage rec {
> +buildPythonPackage (finalAttrs: {
>    pname = "cython";
> -  version = "0.29.37.1";
> +  version = "0.29.37";

What is the benefit of downgrading the version from `.1` to the commit just before?

The only difference seems to be in `.github/workflows/`: https://github.com/cython/cython/compare/0.29.37...0.29.37.1
