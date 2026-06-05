From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpmConfigHook: add support for __structuredAttrs = true
Date: Fri, 05 Jun 2026 19:55:45 +0000
Message-ID: <528517.rc3365027872@nixpkgs.nixlore.dev>
In-Reply-To: <528517.patch.4fb02c0c8fec@nixpkgs.nixlore.dev>
References: <528517@nixpkgs.nixlore.dev> <528517.patch.4fb02c0c8fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528517#discussion_r3365027872
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh b/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh
> @@ -71,9 +71,12 @@ pnpmConfigHook() {
> [...]
>  
>      echo "Installing dependencies"
> -    if [[ -n "$pnpmWorkspaces" ]]; then
> -        local IFS=" "
> -        for ws in $pnpmWorkspaces; do
> +
> +    local -a pnpmWorkspacesArray
> +    concatTo pnpmWorkspacesArray pnpmWorkspaces

Indeed this looks cleaner and eliminates the branch between the legacy and structured attrs path
