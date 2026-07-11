From: "nelind3" <nelind3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/{etc-overlay, avahi}: avahi does not start under immutable /etc
Date: Sat, 11 Jul 2026 20:49:28 +0000
Message-ID: <539763.c4948712199@nixpkgs.nixlore.dev>
In-Reply-To: <539763@nixpkgs.nixlore.dev>
References: <539763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539763#issuecomment-4948712199
X-GitHub-Login: nelind3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yea true. We can probably use systemd-tmpfiles to bind mount `/etc/avahi` to `/var/lib/avahi` and then either symlink `/var/lib/avahi/services` to `/run/current-system/etc/avahi/services` or somehow make the avahi module write it's declarative service files to `/var/lib/avahi/services` instead of putting them in the `/etc` image. Both sound messy to me but the former probably less so? alternatively figure out patching avahi to have behaviour that's more favourable to read-only `/etc` which is cleaner but a lot more work I'd suspect, especially when avahi lacks a nixpkgs maintainer currently
