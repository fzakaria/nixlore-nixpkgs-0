From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pnpm.fetchDeps: output a tarball from fetcherVersion 3
Date: Sun, 14 Dec 2025 18:24:03 +0000
Message-ID: <469950.rc2617382340@nixpkgs.nixlore.dev>
In-Reply-To: <469950.patch.1f37f0809175@nixpkgs.nixlore.dev>
References: <469950@nixpkgs.nixlore.dev> <469950.patch.1f37f0809175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469950#discussion_r2617382340
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh b/pkgs/development/tools/pnpm/fetch-deps/pnpm-config-hook.sh
> @@ -12,10 +12,7 @@ pnpmConfigHook() {
>        exit 1
>      fi
>  
> -    fetcherVersion=1
> -    if [[ -e "${pnpmDeps}/.fetcher-version" ]]; then
> -      fetcherVersion=$(cat "${pnpmDeps}/.fetcher-version")
> -    fi
> +    fetcherVersion=$(cat "${pnpmDeps}/.fetcher-version" || echo 1)

Excellent :).
