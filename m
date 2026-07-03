From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: Nextcloud home directory not automatically created, when specified non-default `home` directory,
Date: Fri, 03 Jul 2026 14:26:04 +0000
Message-ID: <538078.c4877230396@nixpkgs.nixlore.dev>
In-Reply-To: <538078@nixpkgs.nixlore.dev>
References: <538078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538078#issuecomment-4877230396
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Argh, we've had too many iterations on this in the past, so that I conflated multiple different states of the module in my memory, I'm so sorry!!

So: You're right, cfg.home is actually being created via systemd-tmpfiles in here. You mention that specifying it a second time in your config solved your problem. Can you check for me if the entries about `/srv/nextcloud` are twice in `/etc/tmpfiles.d/00-nixos.conf` on your system, please? (That should be the case, just to rule out the obvious thing).

The logs indicate that nextcloud-setup failed at `Jul 03 15:46:53`. Can you check with `journalctl -u systemd-tmpfiles-resetup --since 'Jul 03 15:46:00'` whether that unit was started at that time? That's the one supposed to be urn on system activation that should create `/srv/nextcloud`.

Finally, you mentioned that /srv/nextcloud is a mount. Can you share the configuration for that, please? Is the mountpoint /srv/ or /srv/nextcloud? Can you confirm that it was mounted before your first nixos-rebuild switch?

Apologies again for the confusion on my side. Should've checked my assumptions first, that's kinda what happens when having a lot of iterations over >6 six years on that side 🙈 

Moving forward, I guess the other todo is to check if there are some traps I don't know of re. setting up nextcloud with bind-mounts: on a fresh setup it should be ensured that the mount happens between tmpfiles and nextcloud-setup.
