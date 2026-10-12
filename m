From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mango: import wayland-session.nix
Date: Mon, 12 Oct 2026 00:21:02 +0000
Message-ID: <572987.rc4243846480@nixpkgs.nixlore.dev>
In-Reply-To: <572987.patch.b595f0d7bd0d@nixpkgs.nixlore.dev>
References: <572987@nixpkgs.nixlore.dev> <572987.patch.b595f0d7bd0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572987#discussion_r4243846480
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/mango.nix b/nixos/modules/programs/wayland/mango.nix
> @@ -22,35 +22,36 @@ in
> [...]
> -    # Necessary Wayland plumbing
> -    xdg.portal = {
> -      enable = true;
> -
> -      extraPortals = with pkgs; [
> -        xdg-desktop-portal-wlr
> -        xdg-desktop-portal-gtk
> -      ];

i realized I was being cryptic in my previous comments. I meant `xdg-desktop-portal-wlr` here. You removed it, but wayland sessions.nix doesn't add it (I think). Would be good to confirm that this doesn't have the same effect:

  xdg.portal.wlr.enable = lib.mkIf enableWlrPortal true;
