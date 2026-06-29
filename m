From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-poral: remove broken NIX_XDG_DESKTOP_PORTAL_DIR patch
Date: Mon, 29 Jun 2026 10:49:17 +0000
Message-ID: <529088.c4831626928@nixpkgs.nixlore.dev>
In-Reply-To: <529088@nixpkgs.nixlore.dev>
References: <529088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529088#issuecomment-4831626928
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Has anyone checked the flatpak-portal?

I hadn't, but from a very quick look it's not trivial to make it load portals from everything on XDG_DATA_DIRS, as it looks like that's not currently implemented upstream...

The code you linked to (or rather, the entire [`load_installed_portals`](https://github.com/flatpak/flatpak/blob/d34956a0d8fc73a4133f5cf7bc5fea43b6ce911c/portal/portal-impl.c#L116-L163) in flatpak-portal) looks almost the same as `load_installed_portals` in xdg-desktop-portal before https://github.com/flatpak/xdg-desktop-portal/commit/bb37e260db3f91b93227cb559745468922ca29fd (see https://github.com/flatpak/xdg-desktop-portal/blob/6995e73a80b8d88f77303cae8b20636c0175e8f2/src/xdp-portal-impl.c#L271-L320).

What this bug fixes is "xdg-desktop-portal only loads portals from one directory": to do that for flatpak-portal we'd need the changes from that commit, which at first glance flatpak-portal does not have. If that's the right fix, someone would need to port that change to flatpak-portal.

I think you're right that setting XDG_DESKTOP_PORTAL_DIR for flatpak-portal would allow it to load portals from `/run/current-system/sw/share/xdg-desktop-portal/portals`: it looks like it currently gets `/nix/store/mnsl3b2khzam3jrz3wmvwrb1xs29wa6n-flatpak-1.18.0/share/xdg-desktop-portal/portals` baked in, which won't work... but I don't think it makes sense to do that in nixos/modules/config/xdg/portal.nix (which this PR changes). I'm guessing that should go in nixos/modules/services/desktops/flatpak.nix in a separate PR (assuming it works, I don't use flatpak / don't know how to test this).
