From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-desktop: fix darwin build with Swift compilation
Date: Tue, 20 Oct 2026 01:19:07 +0000
Message-ID: <575618.rc4320521328@nixpkgs.nixlore.dev>
In-Reply-To: <575618.rc4318881778@nixpkgs.nixlore.dev>
References: <575618@nixpkgs.nixlore.dev> <575618.rc4318881778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575618#discussion_r4320521328
X-GitHub-Login: NickCao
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

I don't know how nix sandbox works on macos (or how macos build works in general), does `/usr/lib/swift`  point to stuff on the host or does it actually do something different?
