From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] build-support/php: improve PHP builder stability
Date: Mon, 22 Dec 2025 11:53:43 +0000
Message-ID: <459254.rc2639622868@nixpkgs.nixlore.dev>
In-Reply-To: <459254.rc2639596836@nixpkgs.nixlore.dev>
References: <459254@nixpkgs.nixlore.dev> <459254.rc2639596836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459254#discussion_r2639622868
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/builders/v2/hooks/composer-install-hook.sh b/pkgs/build-support/php/builders/v2/hooks/composer-install-hook.sh
> @@ -35,27 +45,41 @@ composerInstallConfigureHook() {
> [...]
> +    echo -e "\e[32mGenerating optimized autoloader and restoring 'bin' directory...\e[0m"
> +    COMPOSER_DISABLE_NETWORK=1 composer \
> +      "${composerFlags[@]}" \
> +      --no-interaction \
> +      --no-progress \
> +      --optimize-autoloader \
> +      install
> +  fi

This part of the code is executed only when the file `composer.lock` exists. I did this in case the `composerVendor` attribute is provided, without `composer.lock` file. Do you think we should change that? What alternative do you propose?
