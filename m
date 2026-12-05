From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] supertuxkart-server: fix build on darwin
Date: Sat, 05 Dec 2026 10:43:44 +0000
Message-ID: <597828.rc4810549002@nixpkgs.nixlore.dev>
In-Reply-To: <597828.patch.a24deff65c81@nixpkgs.nixlore.dev>
References: <597828@nixpkgs.nixlore.dev> <597828.patch.a24deff65c81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597828#discussion_r4810549002
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/supertuxkart/package.nix b/pkgs/by-name/su/supertuxkart/package.nix
> @@ -89,7 +91,13 @@ stdenv.mkDerivation (finalAttrs: {
>      ++ lib.optional (stdenv.hostPlatform.isWindows || stdenv.hostPlatform.isLinux) libopenglrecorder
>      ++ lib.optional stdenv.hostPlatform.isLinux openal
>      ++ lib.optional stdenv.hostPlatform.isDarwin libsamplerate
> -  );
> +  )
> +  # DLOPEN_MOLTENVK is off in server-only builds on Apple, so the graphics

This is supertuxkart's fault, or our build environment?
