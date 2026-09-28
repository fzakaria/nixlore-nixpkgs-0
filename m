From: "Pheoxy" <Pheoxy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmic-comp: add xrdb to PATH
Date: Mon, 28 Sep 2026 10:42:31 +0000
Message-ID: <565236.rc4121211991@nixpkgs.nixlore.dev>
In-Reply-To: <565236.rc4070222517@nixpkgs.nixlore.dev>
References: <565236@nixpkgs.nixlore.dev> <565236.rc4070222517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565236#discussion_r4121211991
X-GitHub-Login: Pheoxy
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

Good point, the flag only gates xrdb, not Xwayland itself. Would you be happy if I dropped withXWayland (and the module change) and just added xrdb to the wrapper unconditionally? The proper Xwayland flag discussion could then go in a follow-up. @thefossguy does that work for you too, since you suggested the flag?
