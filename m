From: "OldUser101" <OldUser101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cdparanoia-iii: fix build on darwin, add maintainer `olduser101`
Date: Fri, 15 May 2026 17:34:51 +0000
Message-ID: <519402.rc3249882828@nixpkgs.nixlore.dev>
In-Reply-To: <519402.rc3249550480@nixpkgs.nixlore.dev>
References: <519402@nixpkgs.nixlore.dev> <519402.rc3249550480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519402#discussion_r3249882828
X-GitHub-Login: OldUser101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cd/cdparanoia-iii/package.nix b/pkgs/by-name/cd/cdparanoia-iii/package.nix
> @@ -64,73 +64,47 @@ stdenv.mkDerivation (finalAttrs: {
>        })
>      ]
>      ++ lib.optional stdenv.hostPlatform.isMusl ./utils.patch
> -    ++ [
> +    ++ lib.optional stdenv.hostPlatform.isFreeBSD [
>        (fetchpatch {
>          url = "https://raw.githubusercontent.com/freebsd/freebsd-ports/42da4cdf2d9161fea8f7cdfc19aefda7707fadf4/audio/cdparanoia/files/patch-interface_low__interface.h";
>          hash = "sha256-bXrcRFCbU7/7/N+J8VGKGSxIB1m8XwoAlc/KTnt9wN0=";

Ah, missed those. I've just updated them.
