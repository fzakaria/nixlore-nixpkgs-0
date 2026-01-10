From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: fix regression in `buildComposerProject2`
Date: Sat, 10 Jan 2026 14:17:47 +0000
Message-ID: <475201.rc2678705527@nixpkgs.nixlore.dev>
In-Reply-To: <475201.rc2674090733@nixpkgs.nixlore.dev>
References: <475201@nixpkgs.nixlore.dev> <475201.rc2674090733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475201#discussion_r2678705527
X-GitHub-Login: Ma27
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

There's a second possible case which made my alarm bells rang first (which is the motivation I brought this up): we have plenty packages where upstream doesn't want to commit lockfiles into the repo. Now, given that we let composer do the downloading (and that does IIRC happen with a non-existing lockfile as well), you may end up with a not-so-stable hash unintentionally.
