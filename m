From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gnome-themes-extra: disable the GTK2 engine
Date: Wed, 30 Sep 2026 22:06:39 +0000
Message-ID: <568480.c5920555250@nixpkgs.nixlore.dev>
In-Reply-To: <568480@nixpkgs.nixlore.dev>
References: <568480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568480#issuecomment-5920555250
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GTK2 themes are now never built or installed, rather than deleted after the fact. Where it was sensible, we opened upstream PRs for a patchless solution: vinceliuice/WhiteSur-gtk-theme#1437, vinceliuice/Orchis-theme#603 and Fausto-Korpsvart/Everforest-GTK-Theme#36.

`yaru` is bumped to 26.10.3 instead of patched, since upstream removed its GTK2 theme in 26.10.1. `yaru-remix` tracks yaru's tree and only needs to sync, so nothing is upstreamed for now.

All derivations were modernized in the process. `strictDeps` turned up that `hicolor-icon-theme` is needed in the native build inputs for its setup-hook to symlinks inherited icon themes. This also meant that`gnome-themes-extra` gains a `share/icons/hicolor` link that its `HighContrast` → `Adwaita` chain was missing. 

Disabled the GTK3 engine as well, as it does not actually exist and only checks for unnecessary dependencies. The description now says what the package actually contains.

Checking the downstream dependencies, resulted in `regreet` dropping it default dependency via `theme.package`. As it is a GTK4 application all the default themes and icons are always included and aliased internally.

`nixpkgs-review`: 7 packages built; no `gtk+-2` left in any closure.
