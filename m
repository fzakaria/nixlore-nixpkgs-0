From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci: update pinned; ci/update-pinned.sh: 2 misc improvements
Date: Mon, 08 Jun 2026 23:43:00 +0000
Message-ID: <529691.rc3376976565@nixpkgs.nixlore.dev>
In-Reply-To: <529691.patch.089cd8fbaca2@nixpkgs.nixlore.dev>
References: <529691@nixpkgs.nixlore.dev> <529691.patch.089cd8fbaca2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529691#discussion_r3376976565
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/update-pinned.sh b/ci/update-pinned.sh
> @@ -1,8 +1,9 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -i bash -p npins
> +#!nix-shell -i bash -p npins -I nixpkgs=../

This is an improvement vs using `<nixpkgs>` from the impure NIX_PATH, but shouldn't we prefer using the (currently) pinned nixpkgs? Otherwise it's possible that we end up _building_ npins and bash from master.
