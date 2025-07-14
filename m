From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixfmt[-rfc-style]: unstable -> 1.0.0
Date: Mon, 14 Jul 2025 16:29:04 +0000
Message-ID: <425068.rc2205337684@nixpkgs.nixlore.dev>
In-Reply-To: <425068.patch.b3bc1e31d0fc@nixpkgs.nixlore.dev>
References: <425068@nixpkgs.nixlore.dev> <425068.patch.b3bc1e31d0fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425068#discussion_r2205337684
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixfmt/update.sh b/pkgs/by-name/ni/nixfmt/update.sh
> @@ -0,0 +1,27 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p cabal2nix curl jq

Looks like we're also not specifying a nixpkgs revision in our own update script.

If there's no easy way to get the pinned nixpkgs here, should we at least have `-I nixpkgs=.` like many other scripts have?

The downside of using `.` is we're more likely to depend on a package that isn't built by hydra, so perhaps using the user's NIX_PATH is preferable after all.
