From: "r4v3n6101" <r4v3n6101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-desktop: fix darwin build with Swift compilation
Date: Tue, 20 Oct 2026 02:58:10 +0000
Message-ID: <575618.rc4321017919@nixpkgs.nixlore.dev>
In-Reply-To: <575618.rc4318881778@nixpkgs.nixlore.dev>
References: <575618@nixpkgs.nixlore.dev> <575618.rc4318881778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575618#discussion_r4321017919
X-GitHub-Login: r4v3n6101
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

Here, the linker resolves `-L/usr/lib/swift relative` to `SDKROOT`.
I verified with `-Wl`,`-t` that it loads the `.tbd` files from the Apple SDK in `/nix/store/.../MacOSX.sdk/usr/lib/swift`. 
`nixpkgs` explicitly accounts for this behavior in `badPathWithDarwinSdk`: https://github.com/NixOS/nixpkgs/blob/22b14c343186342b73a6f41c14127afed2d9b032/pkgs/build-support/wrapper-common/utils.bash#L121-L133
