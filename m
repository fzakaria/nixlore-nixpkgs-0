From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-desktop: fix darwin build with Swift compilation
Date: Tue, 20 Oct 2026 01:07:37 +0000
Message-ID: <575618.rc4320462851@nixpkgs.nixlore.dev>
In-Reply-To: <575618.rc4318881778@nixpkgs.nixlore.dev>
References: <575618@nixpkgs.nixlore.dev> <575618.rc4318881778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575618#discussion_r4320462851
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
> @@ -107,12 +111,16 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    dontWrapQtApps = true;
>  
> +  # Find the Swift SDK overlays needed by the translation provider.
> +  env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-L/usr/lib/swift";

This one seem to be a bug in tdesktop's cmake, it adds only `usr/lib/swift/macosx` to library search path. Though, tdesktop seem to be only the second application in nixpkgs using swift with cmake.
