From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authentik: add updateScript
Date: Mon, 15 Jun 2026 13:50:21 +0000
Message-ID: <492436.rc3413966234@nixpkgs.nixlore.dev>
In-Reply-To: <492436.rc3406871846@nixpkgs.nixlore.dev>
References: <492436@nixpkgs.nixlore.dev> <492436.rc3406871846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492436#discussion_r3413966234
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/update.sh b/pkgs/by-name/au/authentik/update.sh
> @@ -0,0 +1,190 @@
> [...]
> +set -euo pipefail
> +[[ -z "${XTRACE:-}" ]] || set -x
> +
> +# using UPDATE_NIX_ATTR_PATH to detect if this is being called from update.nix
> +[[ -n "${UPDATE_NIX_ATTR_PATH:-}" ]] && inUpdateNix=1 || inUpdateNix=0
> +
> +show_help() {
> +  cat <<"EOF"

The quotes are intentional, as I also use back ticks in content. The `usage: $0` part should be static and not use interpolation.
