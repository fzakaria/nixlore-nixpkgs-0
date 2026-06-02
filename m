From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpmBuildHook: init and migrate some packages
Date: Tue, 02 Jun 2026 18:11:31 +0000
Message-ID: <487046.rc3343431187@nixpkgs.nixlore.dev>
In-Reply-To: <487046.rc3343061302@nixpkgs.nixlore.dev>
References: <487046@nixpkgs.nixlore.dev> <487046.rc3343061302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487046#discussion_r3343431187
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pn/pnpmBuildHook/pnpm-build-hook.sh b/pkgs/by-name/pn/pnpmBuildHook/pnpm-build-hook.sh
> @@ -0,0 +1,52 @@
> +# shellcheck shell=bash
> +
> +pnpmBuildHook() {
> +    echo "Executing pnpmBuildHook"
> +
> +    if [[ $pnpmRoot ]]; then

With https://github.com/NixOS/nixpkgs/issues/366372, an update script did `set -u` and it also executed package specific hooks like `wrapGAppsHook3` that wasn't prepared for `set -u` and crashed. I believe you it's fine to ignore this kind of error for the pnpm build hook.
