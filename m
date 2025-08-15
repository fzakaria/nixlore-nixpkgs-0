From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nrfutil: fix dynamically linked executable issue and drop darwin support
Date: Fri, 15 Aug 2025 10:45:36 +0000
Message-ID: <433952.rc2278781017@nixpkgs.nixlore.dev>
In-Reply-To: <433952.patch.b49a50ccc92c@nixpkgs.nixlore.dev>
References: <433952@nixpkgs.nixlore.dev> <433952.patch.b49a50ccc92c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433952#discussion_r2278781017
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nr/nrfutil/package.nix b/pkgs/by-name/nr/nrfutil/package.nix
> @@ -38,6 +51,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>        --prefix LD_LIBRARY_PATH : "${
>          lib.makeLibraryPath [
>            segger-jlink-headless
> +          zlib

do we still need to wrap the program if we are using `autoPatchelfHook` ?
