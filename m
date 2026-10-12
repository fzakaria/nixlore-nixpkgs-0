From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: read system config from /etc on Darwin
Date: Mon, 12 Oct 2026 14:39:36 +0000
Message-ID: <571580.rc4249242023@nixpkgs.nixlore.dev>
In-Reply-To: <571580.rc4221288383@nixpkgs.nixlore.dev>
References: <571580@nixpkgs.nixlore.dev> <571580.rc4221288383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571580#discussion_r4249242023
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
> @@ -61,6 +61,8 @@
>    By the time of this release, Homebrew will offer only limited [Tier 3](https://docs.brew.sh/Support-Tiers#tier-3) support for the platform, but MacPorts will likely continue to support it for a long time.
>    We also recommend users consider installing NixOS, which should continue to run on essentially all Intel Macs, especially after Apple stops security support for macOS 26 in 2028.
>  
> +- `git` on Darwin now reads its system configuration from {file}`/etc/gitconfig` and {file}`/etc/gitattributes`, as it already does on Linux and Apple's {command}`/usr/bin/git`. Before, it read only {file}`gitconfig` in its own store path and ignored {file}`/etc`.

I understand that the config is preserved, I just don't think that config option should be an override, rather a config option in nix-darwin or home-manager.

My question to you and @eclairevoyant is whether or not shipping the config as part of the package will leave git broken. I don't think removing/deprecating the override will break it but I'm not a maintainer of git.
