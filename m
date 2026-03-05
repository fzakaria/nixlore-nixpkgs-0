From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-cloudformation-languageserver: init at 1.12.0
Date: Thu, 05 Mar 2026 20:36:00 +0000
Message-ID: <489310.rc2892176737@nixpkgs.nixlore.dev>
In-Reply-To: <489310.r3899500605@nixpkgs.nixlore.dev>
References: <489310@nixpkgs.nixlore.dev> <489310.r3899500605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489310#discussion_r2892176737
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-cloudformation-languageserver/update.sh b/pkgs/by-name/aw/aws-cloudformation-languageserver/update.sh
> @@ -0,0 +1,40 @@
> +#!/usr/bin/env bash
> +set -e
> +
> +SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)
> +OUT_FILE="${SCRIPT_DIR}/sources.json"
> +WORK_DIR=$(mktemp -d)
> +# Auto-detect latest version from GitHub releases
> +VERSION=$(curl -s https://api.github.com/repos/aws-cloudformation/cloudformation-languageserver/releases/latest | jq -r '.tag_name | ltrimstr("v")')

```suggestion
VERSION=$(curl -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} https://api.github.com/repos/aws-cloudformation/cloudformation-languageserver/releases/latest | jq -r '.tag_name | ltrimstr("v")')
```
