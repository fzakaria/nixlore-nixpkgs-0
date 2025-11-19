From: "alyraffauf" <alyraffauf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/orca: Screen reader on by default on non-GNOME desktops, cannot be disabled
Date: Wed, 19 Nov 2025 03:36:19 +0000
Message-ID: <462935.c3550558854@nixpkgs.nixlore.dev>
In-Reply-To: <462935@nixpkgs.nixlore.dev>
References: <462935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462935#issuecomment-3550558854
X-GitHub-Login: alyraffauf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still have not tested on GNOME, but upstream Orca does expect the unit to include this line. I'm not sure how GNOME handles it, surely it does not just turn it on automatically, but this is definitely not how other desktops expect to handle starting/stopping Orca.

That said, as this commit notes, this is the preferred way for GNOME: https://gitlab.gnome.org/GNOME/orca/-/commit/5a415152b31b62cdb78adaf994f3582c5b61f7e3

So I'm not totally sure how to go forward with fixing this, because it does seem like a major issue for non-GNOME desktops.

Other desktop modules set ```services.orca.enable = true;``` by default, so that's where the issue is. Perhaps they shouldn't, and it should instead be a package to include?

Plasma example: https://github.com/NixOS/nixpkgs/blob/89c2b2330e733d6cdb5eae7b899326930c2c0648/nixos/modules/services/desktop-managers/plasma6.nix#L297

Prior to this change, nixos/orca did not enable a systemd service. So I am unsure if this fix should go in the orca module, or in the desktop modules.
