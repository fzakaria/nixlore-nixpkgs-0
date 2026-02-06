From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpmBuildHook: init and migrate some packages
Date: Fri, 06 Feb 2026 18:15:46 +0000
Message-ID: <487046.rc2775427363@nixpkgs.nixlore.dev>
In-Reply-To: <487046.patch.93f0ac6a3b49@nixpkgs.nixlore.dev>
References: <487046@nixpkgs.nixlore.dev> <487046.patch.93f0ac6a3b49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487046#discussion_r2775427363
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pn/pnpmBuildHook/pnpm-build-hook.sh b/pkgs/by-name/pn/pnpmBuildHook/pnpm-build-hook.sh
> @@ -0,0 +1,43 @@
> [...]
> +
> +    if [[ ! -v pnpmBuildScript ]]; then
> +        echo
> +        echo "WARN: no build script was specified"
> +        echo "Defaulting to script 'build'"
> +        echo
> +
> +    fi

I'm fine with leaving this as-in, but `npmBuildHook` requires `npmBuildScript` to be set explicitly: https://github.com/NixOS/nixpkgs/blob/8c82ddcf96da047233f36abefb3963eb25519ba7/pkgs/build-support/node/build-npm-package/hooks/npm-build-hook.sh#L8-L15

Should we be consistent?
