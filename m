From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/niri: add nautilus to systemPackages"
Date: Thu, 04 Dec 2025 06:26:43 +0000
Message-ID: <467223.c3610511091@nixpkgs.nixlore.dev>
In-Reply-To: <467223@nixpkgs.nixlore.dev>
References: <467223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467223#issuecomment-3610511091
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`programs.niri` uses `xdg-desktop-portal-gnome`, and it's FileChooser won't work without nautilus installed, I don't think that we should ship broken software by default.

You can easily disable this behavior with `programs.niri.useNautilus = false;`

Upstream also recommends installing nautilus: https://github.com/YaLTeR/niri/wiki/Important-Software#portals
> Note that if you're using the provided resources/niri-portals.conf, you also need to install the nautilus file manager in order for file chooser dialogues to work properly. This is necessary because xdg-desktop-portal-gnome uses nautilus as the file chooser by default starting from version 47.0.
>
> If you do not want to install nautilus (say you use nemo instead), you can set org.freedesktop.impl.portal.FileChooser=gtk; in niri-portals.conf to use the GTK portal for file chooser dialogues.

Also see this comment from @rebmit.

> When `xdg-desktop-portal-gnome` is installed and `xdg.portal` is enabled, GTK4 applications will default to opening the FileChooser through the portal, even if GTK_USE_PORTAL is not set. If there is no Nautilus in the environment, the FileChooser will be unable to open.
