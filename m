From: "peterwaller-arm" <peterwaller-arm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: enable zstd support
Date: Mon, 31 Aug 2026 16:21:44 +0000
Message-ID: <543183.rc3896309720@nixpkgs.nixlore.dev>
In-Reply-To: <543183.rc3895110519@nixpkgs.nixlore.dev>
References: <543183@nixpkgs.nixlore.dev> <543183.rc3895110519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543183#discussion_r3896309720
X-GitHub-Login: peterwaller-arm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
> @@ -276,6 +277,7 @@ stdenv.mkDerivation (
>      propagatedBuildInputs = [
>        ncurses
>        zlib
> +      zstd

It's likely the right thing. Propagation is needed to make static linking work. i.e. libLLVM.a might end up containing references which require linking libzstd.a for a downstream dependency. Propagation ensures that the downstream dependencies 'see' the library paths for libzstd so they can find it during linking.
