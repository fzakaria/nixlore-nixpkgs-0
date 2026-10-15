From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] context-mode: 1.0.143 -> 1.0.169, install the opencode plugin entry
Date: Thu, 15 Oct 2026 20:56:41 +0000
Message-ID: <567569.rc4288196026@nixpkgs.nixlore.dev>
In-Reply-To: <567569.patch.e6453a99006e@nixpkgs.nixlore.dev>
References: <567569@nixpkgs.nixlore.dev> <567569.patch.e6453a99006e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567569#discussion_r4288196026
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/context-mode/update-zod.sh b/pkgs/by-name/co/context-mode/update-zod.sh
> @@ -0,0 +1,38 @@
> [...]
> +#!nix-shell -i bash -p coreutils curl gnused gnutar jq nodejs nix
> +# shellcheck shell=bash
> +
> +set -eu -o pipefail
> +
> +echo "zod: checking pin against context-mode's package.json"
> +
> +PACKAGE_DIR=$(dirname "$(readlink --canonicalize-existing "${BASH_SOURCE[0]}")")

```suggestion
PACKAGE_DIR=$(dirname "$(readlink "${BASH_SOURCE[0]}")")
```
that is the default
