From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [25.11] pnpm: refactor fetchDeps and configHook to top-level attributes
Date: Thu, 18 Dec 2025 15:02:46 +0000
Message-ID: <472017.rc2631449535@nixpkgs.nixlore.dev>
In-Reply-To: <472017.rc2631159020@nixpkgs.nixlore.dev>
References: <472017@nixpkgs.nixlore.dev> <472017.rc2631159020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472017#discussion_r2631449535
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh b/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh
> @@ -12,6 +12,13 @@ pnpmConfigHook() {
> [...]
>  
> +    if ! command -v "pnpm" &> /dev/null; then
> +      echo "Error: 'pnpm' binary not found in PATH. Consider adding 'pkgs.pnpm' to 'nativeBuildInputs'." >&2
> +      exit 1
> +    fi
> +
> +    echo "Found 'pnpm' with version '$(pnpm --version)'"
> +

It is intended. As (downstream) packages may use the top-level attributes, this is something that should be caught I think
