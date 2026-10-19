From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-desktop: fix darwin build with Swift compilation
Date: Mon, 19 Oct 2026 21:06:19 +0000
Message-ID: <575618.rc4318869537@nixpkgs.nixlore.dev>
In-Reply-To: <575618.patch.22b14c343186@nixpkgs.nixlore.dev>
References: <575618@nixpkgs.nixlore.dev> <575618.patch.22b14c343186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575618#discussion_r4318869537
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
> @@ -107,12 +111,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      # We're allowed to used the API ID of the Snap package:
>      (lib.cmakeFeature "TDESKTOP_API_ID" "611335")
>      (lib.cmakeFeature "TDESKTOP_API_HASH" "d524b414d21f4d37f08684c1df41ac9c")
> -    # swift 6 is not available in nixpkgs
> -    (lib.cmakeBool "DESKTOP_APP_DISABLE_SWIFT6" true)
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    (lib.cmakeFeature "CMAKE_Swift_COMPILER_TARGET" stdenv.hostPlatform.swift.triple)

Why does this have to be set explicitly?
