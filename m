From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] build-support/php: improve PHP builder stability
Date: Wed, 27 May 2026 21:44:48 +0000
Message-ID: <459254.rc3314016253@nixpkgs.nixlore.dev>
In-Reply-To: <459254.patch.00824371bbf4@nixpkgs.nixlore.dev>
References: <459254@nixpkgs.nixlore.dev> <459254.patch.00824371bbf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459254#discussion_r3314016253
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/builders/v2/hooks/composer-install-hook.sh b/pkgs/build-support/php/builders/v2/hooks/composer-install-hook.sh
> @@ -35,27 +45,39 @@ composerInstallConfigureHook() {
> [...]
> +  echo "Running phase: composerInstallBuildHook"
> +
> +  setComposerEnvVariables
>  
> -  echo "Finished composerInstallBuildHook"
> +  echo -e "\e[32mRestoring Composer vendor directory to '${COMPOSER_VENDOR_DIR}'...\e[0m"
> +  cp -r "${composerVendor}/${COMPOSER_VENDOR_DIR}" .
> +  chmod -R +w "${COMPOSER_VENDOR_DIR}"

Some composer plugins like the one used in mediawiki installs the extensions not in the vendor directory but in the extension directory next to it. That is since this change no longer possible and causes a cache miss.
