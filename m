From: "hishpeck" <hishpeck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lycheeslicer: 7.6.6 -> 8.0.3
Date: Tue, 27 Oct 2026 22:02:52 +0000
Message-ID: <571796.c6454718744@nixpkgs.nixlore.dev>
In-Reply-To: <571796@nixpkgs.nixlore.dev>
References: <571796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571796#issuecomment-6454718744
X-GitHub-Login: hishpeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for pushing back on this. I got way too occupied with the fact that Lychee got a rewrite on 8.0. I've dropped the C shim entirely, since I investigated further and saw I can use bubblewrap/FHS options in package.nix:

- machine-id: a tmpfs over /var/lib, the host's /var/lib/* entries rebound on top, and /etc/machine-id ro-bound to /var/lib/dbus/machine-id.
- OAuth URL handler: a read-only .desktop file installed in extraPreBwrapCmds, so the app can't overwrite it with one pointing at the unwrapped binary.

The shim came from other packages I saw on nixpkgs, I thought it might be a good enough solution since it seems to be a pattern, though I have to admit it was overkill. Alternatives I tried too:
 - --ro-bind /etc/machine-id /var/lib/dbus/machine-id directly: bwrap can't create /var/lib/dbus because the host /var is bind-mounted and /var/lib is root-owned.
 - --tmp-overlay /var/lib: overlayfs rejects it as an unprivileged mount on my machine, so I wouldn't rely on it.
 - A systemd.tmpfiles symlink: works, but it's NixOS configuration, which a package can't provide.

Tested on NixOS (Intel Lunar Lake, Mesa 26.2.4): builds, passes nixfmt, the licence is verified with no machine-UUID warning, the URL handler stays correct, and lycheeslicer:// links are forwarded to the running instance.
