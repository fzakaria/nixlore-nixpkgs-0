From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] db{48,53,60,62}: get gentoo patch for gcc15 and Wno-error=incompatible-pointer-types
Date: Mon, 01 Dec 2025 18:36:21 +0000
Message-ID: <466885.rc2578212889@nixpkgs.nixlore.dev>
In-Reply-To: <466885.rc2578166406@nixpkgs.nixlore.dev>
References: <466885@nixpkgs.nixlore.dev> <466885.rc2578166406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466885#discussion_r2578212889
X-GitHub-Login: fabianhjr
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

Here is the whole commit: https://gitweb.gentoo.org/repo/gentoo.git/commit/?id=1ae36006c79ef705252f5f7009e79f6add7dc353

Closing:
- https://bugs.gentoo.org/898074
- https://bugs.gentoo.org/918936
