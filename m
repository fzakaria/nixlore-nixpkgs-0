From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umple: init at 1.37.0
Date: Sun, 28 Jun 2026 16:04:41 +0000
Message-ID: <484566.rc3488153116@nixpkgs.nixlore.dev>
In-Reply-To: <484566.patch.5beb839a5088@nixpkgs.nixlore.dev>
References: <484566@nixpkgs.nixlore.dev> <484566.patch.5beb839a5088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484566#discussion_r3488153116
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umple/update.sh b/pkgs/by-name/um/umple/update.sh
> @@ -0,0 +1,67 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl git nix-update jq
> +set -euo pipefail
> +
> +release=$(curl -s https://api.github.com/repos/umple/umple/releases/latest)

```suggestion
release=$(curl -s ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} https://api.github.com/repos/umple/umple/releases/latest)
```
