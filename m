From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: No EGL / GL configurations available across GPU terminals (Kitty, Ghostty, Alacritty) on Intel Broadwell
Date: Wed, 07 Oct 2026 03:36:01 +0000
Message-ID: <557626.c6030364946@nixpkgs.nixlore.dev>
In-Reply-To: <557626@nixpkgs.nixlore.dev>
References: <557626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557626#issuecomment-6030364946
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This broke the upstream vicinae flake.

Perhaps I wasn't sufficiently clear around the reboots, upgrades and versions.  It's mixing of very different nixpkgs versions which does it.  That can happen in multiple ways, e.g. major `nixos-rebuild switch` without reboot temporarily.

In particular here, using a **flake** will (by default, unfortunately, unless you use `follows` to counter it) mean that you use "their" glibc and all other libs.  But then it will impurely link with `/run/opengl-driver/**` built against *your* NixOS versions of glibc (and a few other libs which can cause similar issues sometimes, too). In a C process, you can't normally have multiple versions of the same-named library/symbol at once, so either of them wins in the end. While glibc goes a long way to ensure great upgrade compatibility, they do not have downgrade compatibility, so this still does cause issues sometimes.
