From: "zinzilulo" <zinzilulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnat{13, 14, 15, 16}, gprbuild, gprbuild-boot, gnatcoll, gpr2, alire, gnatprove: fix build on aarch64-darwin
Date: Sat, 22 Aug 2026 12:47:16 +0000
Message-ID: <539937.rc3836063668@nixpkgs.nixlore.dev>
In-Reply-To: <539937.rc3835927169@nixpkgs.nixlore.dev>
References: <539937@nixpkgs.nixlore.dev> <539937.rc3835927169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539937#discussion_r3836063668
X-GitHub-Login: zinzilulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ada-modules/gnatprove/default.nix b/pkgs/development/ada-modules/gnatprove/default.nix
> @@ -108,6 +109,7 @@ stdenv.mkDerivation {
>    patches = thisSpark.patches or [ ];
>  
>    nativeBuildInputs = [
> +    clang

> Could you replace this with `stdenv.cc`, or does ocamlc specifically ask for clang? Just for non-darwin platforms which use gcc.

This is specially clang on Darwin. I will try replacing it with stdenv.cc and see if that works on aarch64-linux.
