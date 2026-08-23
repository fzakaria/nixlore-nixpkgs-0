From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages: fix makeWrapperArgs
Date: Sun, 23 Aug 2026 20:06:27 +0000
Message-ID: <555828.rc3839472261@nixpkgs.nixlore.dev>
In-Reply-To: <555828.patch.ac28b05cae99@nixpkgs.nixlore.dev>
References: <555828@nixpkgs.nixlore.dev> <555828.patch.ac28b05cae99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555828#discussion_r3839472261
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/luigi/default.nix b/pkgs/development/python-modules/luigi/default.nix
> @@ -43,7 +43,12 @@ buildPythonPackage (finalAttrs: {
>    doCheck = false;
>  
>    # This enables accessing modules stored in cwd
> -  makeWrapperArgs = [ "--prefix PYTHONPATH . :" ];

My fix has the order swapped; but it was wrong before :)

(It should be `--prefix ENV SEP VAL` per `pkgs/build-support/setup-hooks/make-wrapper.sh`)
