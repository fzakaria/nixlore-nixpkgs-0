From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pnpmBuildHook: Fix pnpmFlags location, clarify argument segmentation
Date: Mon, 10 Aug 2026 19:18:21 +0000
Message-ID: <550875.rc3752629976@nixpkgs.nixlore.dev>
In-Reply-To: <550875.rc3752292416@nixpkgs.nixlore.dev>
References: <550875@nixpkgs.nixlore.dev> <550875.rc3752292416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550875#discussion_r3752629976
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pn/pnpmBuildHook/pnpm-build-hook.sh b/pkgs/by-name/pn/pnpmBuildHook/pnpm-build-hook.sh
> @@ -12,15 +12,26 @@ pnpmBuildHook() {
> [...]
> +    # You cannot combine bash formatting operators unfortunately.
> +    local -r buildScript="${pnpmBuildScript:-build}"
> +    local -r workspacesArray=("${pnpmWorkspacesArray[@]/#/--filter=}")
>  
>      echo
>      echo "Running"
> -    echo "pnpm run ${pnpmWorkspacesArray[*]/#/--filter=} ${pnpmBuildScript:-build} ${pnpmBuildFlagsArray[*]}"
> +    echo "pnpm ${pnpmFlagsArray[*]@Q} run ${workspacesArray[*]@Q} ${buildScript@Q} ${pnpmBuildFlagsArray[*]@Q}"

FWIW, `pnpmBuildHook` was backported to 26.05: https://github.com/NixOS/nixpkgs/pull/535759
