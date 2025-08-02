From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd_3_6: init 3.6.4
Date: Sat, 02 Aug 2025 20:16:37 +0000
Message-ID: <430436.rc2249381334@nixpkgs.nixlore.dev>
In-Reply-To: <430436.rc2249372680@nixpkgs.nixlore.dev>
References: <430436@nixpkgs.nixlore.dev> <430436.rc2249372680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430436#discussion_r2249381334
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/etcd/3_6/update.sh b/pkgs/servers/etcd/3_6/update.sh
> @@ -0,0 +1,74 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl gnugrep gnused jq nurl
> +
> +set -x -eu -o pipefail

Update scripts break often. And when it fails we are going to need this. Since the bot keeps logs, it's good being able to know what is going wrong by the bot logs. It is not easy to switch on/off this at nixpkgs, it would require a PR. And there are differences between running the script on my host and by the bot.

Btw, (a long time ago) ryantm suggested me to keep this enabled when I was struggling to sort update script issues.
