From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpmConfigHook: add support for __structuredAttrs = true
Date: Fri, 05 Jun 2026 20:09:42 +0000
Message-ID: <528517.rc3365100072@nixpkgs.nixlore.dev>
In-Reply-To: <528517.rc3365029556@nixpkgs.nixlore.dev>
References: <528517@nixpkgs.nixlore.dev> <528517.rc3365029556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528517#discussion_r3365100072
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh b/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh
> @@ -71,9 +71,12 @@ pnpmConfigHook() {
> [...]
> -    if [[ -n "$pnpmWorkspaces" ]]; then
> -        local IFS=" "
> -        for ws in $pnpmWorkspaces; do
> +
> +    local -a pnpmWorkspacesArray
> +    concatTo pnpmWorkspacesArray pnpmWorkspaces
> +
> +    if [[ "${#pnpmWorkspacesArray[@]}" -gt 0 ]]; then

Yes, it is. I just tested it with a package that doesn't declare `pnpmWorkspaces` and removing that check works fine!
