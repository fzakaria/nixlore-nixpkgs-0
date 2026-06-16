From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-poral: remove broken NIX_XDG_DESKTOP_PORTAL_DIR patch
Date: Tue, 16 Jun 2026 13:19:02 +0000
Message-ID: <529088.c4719180525@nixpkgs.nixlore.dev>
In-Reply-To: <529088@nixpkgs.nixlore.dev>
References: <529088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529088#issuecomment-4719180525
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for picking this up, I kept meaning to come back to it. It's a bit fiddly...

- NixOS always sets this to /run/current-system/sw/share/xdg-desktop-portal/portals. Assuming /run/current-system/sw/share is on XDG_DATA_DIRS (which I think it should be?) that has indeed been redundant since xdg-desktop-portal 1.20.1.
- Dropping the patch is technically backwards-incompatible if anything sets it to a path not on XDG_DATA_DIRS... Searching github, there is code out there (other than home-manager) that sets this, and https://github.com/apkd/Conduit/blob/de53b79a9a93f258db7658a077325dc2bc05c8f5/run-unity-mcp-e2e.cs#L170 *might* be setting it to somewhere unpatched xdg-desktop-portal won't look (since it looks like xdg-desktop-portal always looks in $datadir/xdg-desktop-portal/portals, not plain $datadir/xdg-desktop-portal)... I don't know if this is public enough to need mentioning in release notes or similar (it wasn't exactly a documented interface...)
- When this came up before, jtolnar mentioned (see https://github.com/NixOS/nixpkgs/pull/409904#discussion_r2108939104) that NixOS should add `environment.pathsToLink = [ "share/xdg-desktop-portal/portals" ]`. (It'll work without that change but it's relying on a DE linking /share, see #47173, and with the patch gone it's non-obvious xdg-desktop-portal has that dependency)
