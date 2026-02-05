From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] typ2docx: init at 0.8.0; python3Packages.{saxonche, pdfservices-sdk}: init
Date: Thu, 05 Feb 2026 14:22:03 +0000
Message-ID: <467150.rc2769435814@nixpkgs.nixlore.dev>
In-Reply-To: <467150.patch.6c006d397dc2@nixpkgs.nixlore.dev>
References: <467150@nixpkgs.nixlore.dev> <467150.patch.6c006d397dc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467150#discussion_r2769435814
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typ2docx/update.sh b/pkgs/by-name/ty/typ2docx/update.sh
> @@ -0,0 +1,18 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p common-updater-scripts nix-update jq gnused
> +
> +set -eou pipefail
> +
> +currentVersion=$(nix eval --raw -f . typ2docx.version)
> +latestVersion=$(curl --fail --silent https://api.github.com/repos/sghng/typ2docx/releases/latest | jq --raw-output .tag_name | sed 's/^v//')

```suggestion
latestVersion=$(curl --fail --silent ''${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} https://api.github.com/repos/sghng/typ2docx/releases/latest | jq --raw-output .tag_name | sed 's/^v//')
```
