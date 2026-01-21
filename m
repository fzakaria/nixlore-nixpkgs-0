From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild: switch fails in emergency mode or nixos-enter chroot
Date: Wed, 21 Jan 2026 01:15:54 +0000
Message-ID: <482080.c3775672748@nixpkgs.nixlore.dev>
In-Reply-To: <482080@nixpkgs.nixlore.dev>
References: <482080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482080#issuecomment-3775672748
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this makes sense, since there isn't a complete system up and running, namely no systemd. The only action that really makes sense here is `switch-to-configuration boot` (or wrapped with `nixos-rebuild boot`), which is what is done by `nixos-install` [here](https://github.com/nixos/nixpkgs/blob/b2d066208c069aee9433e7b6f39fd2f130e80be3/pkgs/by-name/ni/nixos-install/nixos-install.sh#L259).

As for the UX, we could detect if there is no dbus system socket to connect to, and present to the user what _might_ be the issue, something like "No system D-Bus instance available, are you running from nixos-enter/chroot?", then tell them to use `boot` instead of the action they chose. How does that sound?
