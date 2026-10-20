From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-desktop: fix darwin build with Swift compilation
Date: Tue, 20 Oct 2026 01:33:22 +0000
Message-ID: <575618.rc4320593872@nixpkgs.nixlore.dev>
In-Reply-To: <575618.rc4318881778@nixpkgs.nixlore.dev>
References: <575618@nixpkgs.nixlore.dev> <575618.rc4318881778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575618#discussion_r4320593872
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

This one better to ask @r4v3n6101 but if I remember right he said in our private talks that compiler attempts to resolve it relatively to the SDK path? Though maybe I misremember and the reason was different.
