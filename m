From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: automatically add testVersion where possible
Date: Thu, 11 Nov 2021 14:02:05 +0000
Message-ID: <144503.rc747524319@nixpkgs.nixlore.dev>
In-Reply-To: <144503.r803828118@nixpkgs.nixlore.dev>
References: <144503@nixpkgs.nixlore.dev> <144503.r803828118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144503#discussion_r747524319
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/add-test-version.sh b/maintainers/scripts/add-test-version.sh
> @@ -0,0 +1,62 @@
> [...]
> +    echo "ERROR:" "$@" > /dev/stderr
> +    exit 1
> +}
> +
> +if [ $# == 0 ]; then
> +    # git checkout pkgs
> +    ALL_PKGS="nix-instantiate --eval -E 'with import ./. {}; lib.attrNames pkgs' --json | jq '.[]' -r"
> +    exec nix-shell -p bash ripgrep ag nixpkgs-fmt --run "$ALL_PKGS | xargs -n1 -P4 -- bash $0"

Why do we need ripgrep and ag?
