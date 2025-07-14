From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixfmt[-rfc-style]: unstable -> 1.0.0
Date: Mon, 14 Jul 2025 16:21:59 +0000
Message-ID: <425068.rc2205324026@nixpkgs.nixlore.dev>
In-Reply-To: <425068.patch.b68cc636d3d1@nixpkgs.nixlore.dev>
References: <425068@nixpkgs.nixlore.dev> <425068.patch.b68cc636d3d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425068#discussion_r2205324026
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flow-control/update.sh b/pkgs/by-name/fl/flow-control/update.sh
> @@ -1,5 +1,5 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -i bash -p bash common-updater-scripts gnused nixfmt-rfc-style
> +#!nix-shell -i bash -p bash common-updater-scripts gnused nixfmt

This shebang is using the impure `NIX_PATH` with no `-I nixpkgs=.`; so packages will come from whatever nixpkgs channel happens to be configured on the user's system.

It seems like update scripts are using a mix of deferring to `NIX_PATH` vs specifying `-I nixpkgs=.`.
