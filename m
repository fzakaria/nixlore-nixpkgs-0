From: "eana" <eana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] context-mode: 1.0.143 -> 1.0.169, install the opencode plugin entry
Date: Fri, 16 Oct 2026 14:39:04 +0000
Message-ID: <567569.rc4295833610@nixpkgs.nixlore.dev>
In-Reply-To: <567569.rc4288196026@nixpkgs.nixlore.dev>
References: <567569@nixpkgs.nixlore.dev> <567569.rc4288196026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567569#discussion_r4295833610
X-GitHub-Login: eana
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

Keeping `--canonicalize-existing`. GNU `readlink` prints nothing and exits 1 when the argument is not a symlink, which aborts the script under `set -e`. `nix-update` runs this from its store path, which is not a symlink, so the flag is load-bearing. It also matches the pattern `codex/update-librusty.sh` uses.
