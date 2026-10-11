From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mango: import wayland-session.nix
Date: Sun, 11 Oct 2026 22:27:55 +0000
Message-ID: <572987.rc4243516296@nixpkgs.nixlore.dev>
In-Reply-To: <572987.patch.b595f0d7bd0d@nixpkgs.nixlore.dev>
References: <572987@nixpkgs.nixlore.dev> <572987.patch.b595f0d7bd0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572987#discussion_r4243516296
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/mango.nix b/nixos/modules/programs/wayland/mango.nix
> @@ -22,35 +22,41 @@ in
> [...]
> +
> +        # Necessary Wayland plumbing
> +        xdg.portal = {
> +          enable = true;
> +
> +          extraPortals = with pkgs; [
> +            xdg-desktop-portal-wlr
> +            xdg-desktop-portal-gtk

```
  xdg.portal.extraPortals = lib.mkIf enableGtkPortal [
    pkgs.xdg-desktop-portal-gtk
  ];
```

This is from the wayland-session.nix file. So you could probably remove this from the mango module since it now redundant
