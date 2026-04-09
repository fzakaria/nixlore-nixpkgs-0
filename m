From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/make-disk-image: add some semblance of support for cross
Date: Thu, 09 Apr 2026 03:35:12 +0000
Message-ID: <508120.rc3055340540@nixpkgs.nixlore.dev>
In-Reply-To: <508120.patch.c407d4452fc9@nixpkgs.nixlore.dev>
References: <508120@nixpkgs.nixlore.dev> <508120.patch.c407d4452fc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508120#discussion_r3055340540
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
> @@ -657,8 +659,12 @@ let
>      echo "file ${format}-image $out/${filename}" >> $out/nix-support/hydra-build-products
>    '';
>  
> +  hostPkgs = import pkgs.path {

This should be guarded behind a `stdenv.hostPlatform != stdenv.buildPlatform`.
