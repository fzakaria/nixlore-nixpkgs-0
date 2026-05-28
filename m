From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] build-support/php: improve PHP builder stability
Date: Thu, 28 May 2026 09:11:49 +0000
Message-ID: <459254.rc3316628145@nixpkgs.nixlore.dev>
In-Reply-To: <459254.rc3314016253@nixpkgs.nixlore.dev>
References: <459254@nixpkgs.nixlore.dev> <459254.rc3314016253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459254#discussion_r3316628145
X-GitHub-Login: piotrkwiecinski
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

We have additional paths added in https://github.com/NixOS/nixpkgs/pull/475201/changes#diff-3ae8e0b0e976564b5452156a8060bce56015c4f41d197c96966a1c93e02de044R60-R71 with extra paths. Maybe we could extend it even more.
