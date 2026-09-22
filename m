From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmic-comp: add xrdb to PATH
Date: Tue, 22 Sep 2026 09:32:26 +0000
Message-ID: <565236.rc4070222517@nixpkgs.nixlore.dev>
In-Reply-To: <565236.patch.d04cdd859c37@nixpkgs.nixlore.dev>
References: <565236@nixpkgs.nixlore.dev> <565236.patch.d04cdd859c37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565236#discussion_r4070222517
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-comp/package.nix b/pkgs/by-name/co/cosmic-comp/package.nix
> @@ -60,6 +62,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>  
> +  # With Xwayland, cosmic-comp calls out to `xrdb -merge` to set
> +  # `Xcursor.size` and `Xcursor.theme` for X11 clients (src/xwayland.rs,
> +  # upstream pop-os/cosmic-comp#1976). Without it on PATH it logs
> +  # "`xrdb` not found, cannot update Xresources." and X11 clients fall back
> +  # to libXcursor's screen-derived default cursor size.
> +  preFixup = lib.optionalString withXWayland ''
> +    libcosmicAppWrapperArgs+=(--prefix PATH : ${lib.makeBinPath [ xrdb ]})

If all the `withXWayland` override does is add `xrdb` to the package wrapper and not `xwayland`, it seems like a misnomer
