From: "zinzilulo" <zinzilulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnat{13, 14, 15, 16}, gprbuild, gprbuild-boot, gnatcoll, gpr2, alire, gnatprove: fix build on aarch64-darwin
Date: Fri, 21 Aug 2026 10:50:29 +0000
Message-ID: <539937.rc3829594606@nixpkgs.nixlore.dev>
In-Reply-To: <539937.rc3829492677@nixpkgs.nixlore.dev>
References: <539937@nixpkgs.nixlore.dev> <539937.rc3829492677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539937#discussion_r3829594606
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

> This might be fixed by adding `gnat.cc` to buildInputs, so that it can try and search for libgnarl? where does this actually come from?

I’m not sure if adding `gnat.cc` will solve this problem. Even if it does, this approach would require adding `gnat.cc` to every package that uses `gprbuild`, which I don’t think is ideal. Another approach could be patching the binary to add `rpath`, but in that case, we’d need to generate the path with a version string, which I don’t think is preferable either.
