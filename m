From: "zinzilulo" <zinzilulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnat{13, 14, 15, 16}, gprbuild, gprbuild-boot, gnatcoll, gpr2, alire, gnatprove: fix build on aarch64-darwin
Date: Fri, 21 Aug 2026 12:53:54 +0000
Message-ID: <539937.rc3830332414@nixpkgs.nixlore.dev>
In-Reply-To: <539937.rc3829492677@nixpkgs.nixlore.dev>
References: <539937@nixpkgs.nixlore.dev> <539937.rc3829492677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539937#discussion_r3830332414
X-GitHub-Login: zinzilulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ada-modules/gprbuild/default.nix b/pkgs/development/ada-modules/gprbuild/default.nix
> @@ -47,14 +47,6 @@ stdenv.mkDerivation {
> [...]
>    };
>  
> -  patches =
> -    gprbuild-boot.patches
> -    # Fixes gprbuild being linked statically always. Based on the AUR's patch:
> -    # https://aur.archlinux.org/cgit/aur.git/plain/0001-Makefile-build-relocatable-instead-of-static-binary.patch?h=gprbuild&id=bac524c76cd59c68fb91ef4dfcbe427357b9f850
> -    ++ lib.optionals (!stdenv.hostPlatform.isStatic) [
> -      ./gprbuild-relocatable-build.patch

> By the looks of this, it's dependent on the `nixpkgs-gnat.xml` file. Maybe something there is going wrong on Darwin? Can check this. I'll have a look into this later unless you want too.

That will be great. I will keep the derivation as it is for now. Let me know if you have updates on this.
