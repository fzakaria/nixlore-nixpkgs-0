From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pnpm.fetchDeps: output a tarball from fetcherVersion 3
Date: Sun, 14 Dec 2025 17:58:51 +0000
Message-ID: <469950.rc2617367261@nixpkgs.nixlore.dev>
In-Reply-To: <469950.patch.1f37f0809175@nixpkgs.nixlore.dev>
References: <469950@nixpkgs.nixlore.dev> <469950.patch.1f37f0809175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469950#discussion_r2617367261
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/fetch-deps/serve.nix b/pkgs/development/tools/pnpm/fetch-deps/serve.nix
> @@ -2,18 +2,25 @@
> [...]
>  
>    text = ''
>      storePath=$(mktemp -d)
>  
> +    fetcherVersion=1
> +    if [[ -e "${pnpmDeps}/.fetcher-version" ]]; then
> +      fetcherVersion=$(cat "${pnpmDeps}/.fetcher-version")
> +    fi

Nit: Personal style that fits better functional programming languages environment:

```suggestion
    if [[ -e "${pnpmDeps}/.fetcher-version" ]]; then
      fetcherVersion=$(cat "${pnpmDeps}/.fetcher-version")
    else
      fetcherVersion=1
    fi
```

Or perhaps even:

```suggestion
   fetcherVersion=$(cat "${pnpmDeps}/.fetcher-version" || echo 1)
```
