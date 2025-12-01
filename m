From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] db{48,53,60,62}: get gentoo patch for gcc15 and Wno-error=incompatible-pointer-types
Date: Mon, 01 Dec 2025 19:01:06 +0000
Message-ID: <466885.rc2578277276@nixpkgs.nixlore.dev>
In-Reply-To: <466885.rc2578166406@nixpkgs.nixlore.dev>
References: <466885@nixpkgs.nixlore.dev> <466885.rc2578166406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466885#discussion_r2578277276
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

Still not sure why it does not error out in nixpkgs the same way (tried to override with `stdenv = clangStdenv`, `pkgsMusl.db` and `pkgsLLVM.db`, but none of them had this error).
Seems to fix something, so it is probably fine.
But `db48` (same version they have in patch name `4.8.30`) builds with gcc15 with no fixes at all and other versions build with `NIX_CFLAGS_COMPILE`.
