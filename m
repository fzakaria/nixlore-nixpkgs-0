From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hdf5: add official ros3Support nix argument
Date: Sun, 08 Nov 2026 16:45:23 +0000
Message-ID: <584996.rc4506971942@nixpkgs.nixlore.dev>
In-Reply-To: <584996.patch.5bf46ae09605@nixpkgs.nixlore.dev>
References: <584996@nixpkgs.nixlore.dev> <584996.patch.5bf46ae09605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584996#discussion_r4506971942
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

@markuskowa are we sure it is OK to just not add this `postInstall` in the hdf5 expression?
