From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: Fix Python deps, the third time
Date: Tue, 26 Aug 2025 00:49:11 +0000
Message-ID: <436516.rc2299449279@nixpkgs.nixlore.dev>
In-Reply-To: <436516.rc2298214701@nixpkgs.nixlore.dev>
References: <436516@nixpkgs.nixlore.dev> <436516.rc2298214701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436516#discussion_r2299449279
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -170,7 +170,10 @@ stdenv.mkDerivation (finalAttrs: {
>      perl
>  
>      # Don't change this to python3 and python3.pkgs.*, breaks cross-compilation
> -    (python3Packages.python.withPackages (ps: with ps; [ distlib ]))
> +    # And don't use `python.withPackages` directly, use `python.pythonOnBuildForHost.withPackages` instead
> +    # because the result of `withPackages` doesn't get respliced

Changed the comments to be better
