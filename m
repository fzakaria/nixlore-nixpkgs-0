From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: fix regression in `buildComposerProject2`
Date: Fri, 09 Jan 2026 09:00:32 +0000
Message-ID: <475201.rc2675379328@nixpkgs.nixlore.dev>
In-Reply-To: <475201.rc2674094191@nixpkgs.nixlore.dev>
References: <475201@nixpkgs.nixlore.dev> <475201.rc2674094191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475201#discussion_r2675379328
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/builders/v2/hooks/composer-install-hook.sh b/pkgs/build-support/php/builders/v2/hooks/composer-install-hook.sh
> @@ -57,13 +57,31 @@ composerInstallBuildHook() {
> [...]
> +    if [[ -e "${composerVendor}/${installer_path}" ]]; then
> +      echo -e "\e[32mRestoring custom installer path: ${installer_path}\e[0m"
> +      mkdir -p "$(dirname "${installer_path}")"
> +      cp -ar "${composerVendor}/${installer_path}" "${installer_path}"
> +      # Strip out the git repositories
> +      find "${installer_path}" -name .git -type d -prune -print -exec rm -rf {} ";" || true
> +      chmod -R +w "${installer_path}"
> +    fi

If I remember correctly there is a use case in projects outside nixpkgs repo in which we still could end up with .git dir. I'll try to dig it out so we can mention it here.
