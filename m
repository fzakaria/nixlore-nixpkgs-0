From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [25.11] pnpm: refactor fetchDeps and configHook to top-level attributes
Date: Thu, 18 Dec 2025 13:43:19 +0000
Message-ID: <472017.rc2631159020@nixpkgs.nixlore.dev>
In-Reply-To: <472017.patch.a9d0a5c11f60@nixpkgs.nixlore.dev>
References: <472017@nixpkgs.nixlore.dev> <472017.patch.a9d0a5c11f60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472017#discussion_r2631159020
X-GitHub-Login: gepbird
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

I think this is causing rebuilds to all pnpm packages, is it intended?
