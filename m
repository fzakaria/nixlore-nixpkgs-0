From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/waybar: Custom modules do not have access to installed packages
Date: Wed, 16 Jul 2025 14:53:13 +0000
Message-ID: <425797.c3078996917@nixpkgs.nixlore.dev>
In-Reply-To: <425797@nixpkgs.nixlore.dev>
References: <425797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425797#issuecomment-3078996917
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly I'm a _little_ surprised that `/usr/bin/env` isn't accessible for systemd services, but the rest of it I'm not terribly surprised by. I've never run into this issue since I've always started `waybar` through the WM configuration, which inherited the `PATH` with all my binaries.

Here's some workarounds I can think of, involving making a derivation:
1) add an `export PATH="@path@"` variable to the top of your script which has `PATH` extended via a combination of `substituteInPlace` and `lib.makeBinPath`
2) use placeholder variables in place of where you want binaries, then `substituteInPlace` em
3) create the _entire_ shell script via a derivation, like `writeShellApplication`
