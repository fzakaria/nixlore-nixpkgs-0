From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hdf5: add official ros3Support nix argument
Date: Mon, 09 Nov 2026 15:41:00 +0000
Message-ID: <584996.rc4514637242@nixpkgs.nixlore.dev>
In-Reply-To: <584996.rc4506971942@nixpkgs.nixlore.dev>
References: <584996@nixpkgs.nixlore.dev> <584996.rc4506971942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584996#discussion_r4514637242
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -2387,13 +2387,9 @@ let
>  
>      Rhdf5lib =
>        let
> -        hdf5 = pkgs.hdf5.overrideAttrs (attrs: {
> -          cmakeFlags = (attrs.cmakeFlags or [ ]) ++ [ "-DHDF5_ENABLE_ROS3_VFD:BOOL=TRUE" ];
> -          buildInputs = (attrs.buildInputs or [ ]) ++ [ pkgs.curl ];
> -          postInstall = (attrs.postInstall or "") + ''
> -            cp src/libhdf5.settings $dev/lib

Maybe let's ask @jbedo - author of a4664b81962c06bcf5a7e028554125d57feac200 .
