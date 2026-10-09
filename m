From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pnpmBuildHook: Fix pnpmFlags location, clarify argument segmentation
Date: Fri, 09 Oct 2026 20:55:19 +0000
Message-ID: <550875.rc4234475788@nixpkgs.nixlore.dev>
In-Reply-To: <550875.patch.f4716ca6b5bf@nixpkgs.nixlore.dev>
References: <550875@nixpkgs.nixlore.dev> <550875.patch.f4716ca6b5bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550875#discussion_r4234475788
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pn/pnpmBuildHook/pnpm-build-hook.sh b/pkgs/by-name/pn/pnpmBuildHook/pnpm-build-hook.sh
> @@ -12,15 +12,21 @@ pnpmBuildHook() {
> [...]
> -    echo "pnpm run ${pnpmWorkspacesArray[*]/#/--filter=} ${pnpmBuildScript:-build} ${pnpmBuildFlagsArray[*]}"
> +    echo "pnpm ${pnpmFlagsArray[*]@Q} run ${workspacesArray[*]@Q} ${buildScript@Q} ${pnpmBuildFlagsArray[*]@Q}"
>      echo
>  
> -    if ! pnpm run "${pnpmWorkspacesArray[@]/#/--filter=}" "${pnpmBuildScript:-build}" "${pnpmBuildFlagsArray[@]}"; then
> +    if ! pnpm "${pnpmFlagsArray[@]}" run "${workspacesArray[@]}" "${buildScript}" "${pnpmBuildFlagsArray[@]}"; then
>          echo
>          echo "ERROR: 'pnpm run ${pnpmBuildScript:-build}' failed"

```suggestion
        echo "ERROR: 'pnpm run ${buildScript}' failed"
```
