From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] db{48,53,60,62}: get gentoo patch for gcc15 and Wno-error=incompatible-pointer-types
Date: Mon, 01 Dec 2025 18:19:53 +0000
Message-ID: <466885.rc2578166406@nixpkgs.nixlore.dev>
In-Reply-To: <466885.patch.4e7384feb29e@nixpkgs.nixlore.dev>
References: <466885@nixpkgs.nixlore.dev> <466885.patch.4e7384feb29e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466885#discussion_r2578166406
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/db/generic.nix b/pkgs/development/libraries/db/generic.nix
> @@ -29,7 +30,14 @@ stdenv.mkDerivation (
>      # configure checks to work incorrectly with clang 16.
>      nativeBuildInputs = [ autoreconfHook ];
>  
> -    patches = extraPatches;
> +    patches = [
> +      (fetchpatch {
> +        name = "gcc15.patch";
> +        url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/sys-libs/db/files/db-4.8.30-tls-configure.patch?id=1ae36006c79ef705252f5f7009e79f6add7dc353";

Is this patch related to some runtime/build error other than `incompatible-pointer-types` ?
All versions seem to build for me with just `NIX_CFLAGS_COMPILE` below.
