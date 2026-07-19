From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stamp: init at 0-unstable-2026-07-14
Date: Sun, 19 Jul 2026 09:39:00 +0000
Message-ID: <538354.c5015234602@nixpkgs.nixlore.dev>
In-Reply-To: <538354@nixpkgs.nixlore.dev>
References: <538354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538354#issuecomment-5015234602
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

got this working against a Postfix email setup (IMAP + SMTP), required [this](https://github.com/NixOS/nixpkgs/pull/543460) fix.

in case it helps other readers, Stamp does not have its own account configuration; it reads account details from evolution-data-server (which itself is frequently configured via the `gnome-online-accounts-gtk` GUI -- as per above -- or the `evolution` mail client). i was unable to get either GOA nor the evolution GUI to create compatible accounts against my own mail server. AFAICT Stamp only _officially_ supports accounts which expose themselves as a "collection" (think: Google, Yahoo, etc which expose mail + calendar + contacts all in one), but i was able to hack a simple IMAP/SMTP account into the appropriate shape. i populated [these four](https://git.uninsane.org/colin/nix-files/src/commit/651f816870d5b2e0cc16dbd32d1e3d6e07a6ee4d/hosts/common/programs/stamp) .source files into ~/.config/evolution/sources/ and then launched `evolution-source-registry.service` from the `evolution` package.

after the difficulty of configuring it, this is really nice and surprisingly far along (functional enough to be my primary client, i believe)! thanks for packaging it ❤️
