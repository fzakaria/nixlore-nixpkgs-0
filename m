From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: fix regression in `buildComposerProject2`
Date: Fri, 09 Jan 2026 09:17:13 +0000
Message-ID: <475201.rc2675428162@nixpkgs.nixlore.dev>
In-Reply-To: <475201.rc2674090733@nixpkgs.nixlore.dev>
References: <475201@nixpkgs.nixlore.dev> <475201.rc2674090733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475201#discussion_r2675428162
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/builders/v2/hooks/composer-install-hook.sh b/pkgs/build-support/php/builders/v2/hooks/composer-install-hook.sh
> @@ -57,13 +57,31 @@ composerInstallBuildHook() {
> [...]
> +      find "${installer_path}" -name .git -type d -prune -print -exec rm -rf {} ";" || true
> +      chmod -R +w "${installer_path}"
> +    fi
> +  done
> +
> +  # Run this only if composer.lock is available.
> +  # e.g., php-codesniffer doesn't need a composer.lock file.
> +  if [[ -f "composer.lock" ]]; then

That's quite obvious for me that "no composer.lock" means "no dependencies", but yeah let's add it if you want.
