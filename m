From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pnpmBuildHook: Fix pnpmFlags location, clarify argument segmentation
Date: Mon, 12 Oct 2026 15:19:22 +0000
Message-ID: <550875.rc4249640522@nixpkgs.nixlore.dev>
In-Reply-To: <550875.rc4234475788@nixpkgs.nixlore.dev>
References: <550875@nixpkgs.nixlore.dev> <550875.rc4234475788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550875#discussion_r4249640522
X-GitHub-Login: RossSmyth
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

If someone else has a review of substance I will make these changes. Otherwise I consider them to be nits that do not require they own dedicated changes.
