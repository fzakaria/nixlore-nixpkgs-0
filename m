From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpPackages.php-cs-fixer: 3.95.30 -> 3.95.32; fix update script
Date: Tue, 24 Nov 2026 16:16:24 +0000
Message-ID: <592636.rc4683005847@nixpkgs.nixlore.dev>
In-Reply-To: <592636.patch.b84061d8e1c9@nixpkgs.nixlore.dev>
References: <592636@nixpkgs.nixlore.dev> <592636.patch.b84061d8e1c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592636#discussion_r4683005847
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/php-cs-fixer/update.sh b/pkgs/development/php-packages/php-cs-fixer/update.sh
> @@ -23,7 +23,24 @@ trap 'rm -rf -- "${TMPDIR}"' EXIT
>  
>  git clone --depth 1 --branch "${GIT_VERSION}" https://github.com/PHP-CS-Fixer/PHP-CS-Fixer.git "${TMPDIR}/php-cs-fixer"
>  rm -f "${TMPDIR}/php-cs-fixer/composer.lock"
> +# Resolve for the oldest PHP in nixpkgs
> +OLDEST_PHP=$(nix eval --raw --impure --expr '

I'm not sure if this is the best idea, but wouldn't require manual updates of php version for nix-shell like we had above.
