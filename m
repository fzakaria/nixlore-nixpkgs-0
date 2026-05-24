From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-desktop-bin: init at 3.6.2
Date: Sun, 24 May 2026 14:09:37 +0000
Message-ID: <514489.rc3294779115@nixpkgs.nixlore.dev>
In-Reply-To: <514489.patch.1ccf711b92e9@nixpkgs.nixlore.dev>
References: <514489@nixpkgs.nixlore.dev> <514489.patch.1ccf711b92e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514489#discussion_r3294779115
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-desktop-bin/update.sh b/pkgs/by-name/gi/github-desktop-bin/update.sh
> @@ -0,0 +1,14 @@
> +#!/usr/bin/env nix-shell
> +#! nix-shell -I ../../../.. -i bash -p coreutils curl jq gnused
> +
> +set -euo pipefail
> +
> +cd "$(dirname "${BASH_SOURCE[0]}")"
> +
> +apiResponse=$(curl https://api.github.com/repos/desktop/desktop/releases/latest)

```suggestion
apiResponse=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} https://api.github.com/repos/desktop/desktop/releases/latest)
```
