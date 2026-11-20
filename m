From: "adamwett" <adamwett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workerd: init at 1.20261022.1
Date: Fri, 20 Nov 2026 21:27:43 +0000
Message-ID: <578422.rc4647932932@nixpkgs.nixlore.dev>
In-Reply-To: <578422.patch.e876577a12dd@nixpkgs.nixlore.dev>
References: <578422@nixpkgs.nixlore.dev> <578422.patch.e876577a12dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578422#discussion_r4647932932
X-GitHub-Login: adamwett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/workerd/update.sh b/pkgs/by-name/wo/workerd/update.sh
> @@ -0,0 +1,27 @@
> [...]
> +#! nix-shell -i bash -p gnused nix nodejs
> +
> +set -euo pipefail
> +cd "$(dirname "${BASH_SOURCE[0]}")"
> +
> +version=$(npm view workerd version)
> +
> +if [[ "$UPDATE_NIX_OLD_VERSION" == "$version" ]]; then

suggestion (non-blocking): when someone runs this script by hand, there will be an undefined variable, and `set -u` will make it abort. to keep it alive you can use an empty string when the var is missing.

```suggestion
if [[ "${UPDATE_NIX_OLD_VERSION:-}" == "$version" ]]; then
```
