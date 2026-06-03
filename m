From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpmBuildHook: init and migrate some packages
Date: Wed, 03 Jun 2026 10:47:42 +0000
Message-ID: <487046.rc3347835892@nixpkgs.nixlore.dev>
In-Reply-To: <487046.patch.93f0ac6a3b49@nixpkgs.nixlore.dev>
References: <487046@nixpkgs.nixlore.dev> <487046.patch.93f0ac6a3b49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487046#discussion_r3347835892
X-GitHub-Login: K900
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
> +      pushd "$pnpmRoot"

Also, nitpick, this (and other `pushd`/`popd` invocations) should probably be `&> /dev/null`.
