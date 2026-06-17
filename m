From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-poral: remove broken NIX_XDG_DESKTOP_PORTAL_DIR patch
Date: Wed, 17 Jun 2026 13:40:38 +0000
Message-ID: <529088.c4730867625@nixpkgs.nixlore.dev>
In-Reply-To: <529088@nixpkgs.nixlore.dev>
References: <529088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529088#issuecomment-4730867625
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @marienz, when I look at the xdg-portal module I already see `environment.pathsToLink = [ "share/xdg-desktop-portal/portals" ]`
> 
> https://github.com/NixOS/nixpkgs/blob/3c7c695b00728364597fad99f329a1bf8bc73372/nixos/modules/config/xdg/portal.nix#L146

You're right, my bad, I should've checked.

And /run/current-system/sw/share looks like it's always on XDG_DATA_DIRS via https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/environment.nix.

So I think the only possible concern is "does anything outside NixOS rely on NIX_XDG_DESKTOP_PORTAL_DIR for something not found via XDG_DATA_DIRS (home-manager's use looks ok).
