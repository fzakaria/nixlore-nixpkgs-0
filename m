From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd_3_6: init 3.6.4
Date: Sat, 02 Aug 2025 19:47:07 +0000
Message-ID: <430436.rc2249372680@nixpkgs.nixlore.dev>
In-Reply-To: <430436.r3081211041@nixpkgs.nixlore.dev>
References: <430436@nixpkgs.nixlore.dev> <430436.r3081211041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430436#discussion_r2249372680
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/etcd/3_6/update.sh b/pkgs/servers/etcd/3_6/update.sh
> @@ -0,0 +1,74 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl gnugrep gnused jq nurl
> +
> +set -x -eu -o pipefail

Two nits:
- Do we really need `-x`, assuming that this script isn't buggy? To me it just adds noise...
- This could be `set -euxo pipefail`, but who am I kidding that doesn't matter in the slightest 😅
