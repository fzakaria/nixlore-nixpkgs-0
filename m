From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] afterstep: fix build with c23
Date: Sun, 28 Dec 2025 22:44:29 +0000
Message-ID: <474596.rc2649972893@nixpkgs.nixlore.dev>
In-Reply-To: <474596.patch.e08163e0ceed@nixpkgs.nixlore.dev>
References: <474596@nixpkgs.nixlore.dev> <474596.patch.e08163e0ceed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474596#discussion_r2649972893
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/af/afterstep/package.nix b/pkgs/by-name/af/afterstep/package.nix
> @@ -36,6 +36,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>        hash = "sha256-aGMTyojzXEHGjO9lMT6dwLl01Fd333BUuCIX0FU9ac4=";
>      })
> +
> +    # fix build with c23
> +    #   fs.c:821:66: error: passing argument 4 of 'qsort' from incompatible pointer type [-Wincompatible-pointer-types]
> +    #   Ident.c:326:1: error: conflicting types for 'make_ident_window'; have 'Window(int,  int)' {aka 'long unsigned int(int,  int)'}
> +    #   menuitem.c:85:11: error: conflicting types for 'CreateMenuData'; have 'MenuData *(char *)'
> +    ./fix-build-with-c23.patch

I think the title of this patch is wrong, gcc is currently using standard C17, and this project does not set C23
