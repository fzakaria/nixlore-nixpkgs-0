From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gnome-keyring: keyring sometimes fails to unlock after login
Date: Sat, 22 Aug 2026 12:09:20 +0000
Message-ID: <504370.c5380350910@nixpkgs.nixlore.dev>
In-Reply-To: <504370@nixpkgs.nixlore.dev>
References: <504370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504370#issuecomment-5380350910
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The gdm 50.1 → 50.2 update (https://github.com/NixOS/nixpkgs/pull/550867) pulls in an upstream regression in gdm ([upstream bug report](https://gitlab.gnome.org/GNOME/gdm/-/work_items/1090)) which causes its PAM agent to reject LUKS passphrases cached by systemd. The [upstream fix](https://gitlab.gnome.org/GNOME/gdm/-/commit/272a677e543541e87958c45d7b564784040c3eb5) will probably land in the next gdm release.

As a workaround you can switch to systemd's `pam_systemd_loadkey`, see https://github.com/NixOS/nixpkgs/issues/417965#issuecomment-5264164324 for a drop-in Nix configuration fix. Perhaps this also helps OP (sorry for hijacking your issue).
