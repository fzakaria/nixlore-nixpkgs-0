From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.imageio: fix build, enable most tests
Date: Thu, 24 Jul 2025 06:24:43 +0000
Message-ID: <427800.rc2227548292@nixpkgs.nixlore.dev>
In-Reply-To: <427800.patch.ffa9e79f2925@nixpkgs.nixlore.dev>
References: <427800@nixpkgs.nixlore.dev> <427800.patch.ffa9e79f2925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427800#discussion_r2227548292
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imageio/default.nix b/pkgs/development/python-modules/imageio/default.nix
> @@ -41,11 +52,15 @@ buildPythonPackage rec {
> [...]
> -      libgl = "${libGL.out}/lib/libGL${stdenv.hostPlatform.extensions.sharedLibrary}";
> -    })
> -  ];
> +  postPatch =
> +    ''
> +      # These tests require the old and vulnerable freeimage binaries; skip.
> +      rm tests/test_freeimage.py
> +    ''

While we're at it, can this be done with `disabledTestPaths`?
