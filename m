From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pnpmBuildHook: Fix pnpmFlags location, clarify argument segmentation
Date: Mon, 10 Aug 2026 18:54:22 +0000
Message-ID: <550875.rc3752459324@nixpkgs.nixlore.dev>
In-Reply-To: <550875.rc3752277850@nixpkgs.nixlore.dev>
References: <550875@nixpkgs.nixlore.dev> <550875.rc3752277850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550875#discussion_r3752459324
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pn/pnpmBuildHook/pnpm-build-hook.sh b/pkgs/by-name/pn/pnpmBuildHook/pnpm-build-hook.sh
> @@ -12,15 +12,26 @@ pnpmBuildHook() {
> [...]
>  
> +    local -a pnpmFlagsArray
> +    concatTo pnpmFlagsArray pnpmFlags
> +
> +    if (( ${#pnpmWorkspacesArray[@]} > 0 )); then
> +      # Makes the log output useful, without it just prints nothing.
> +      pnpmFlagsArray+=("--stream")
> +    fi

Perhaps, I don't really know how `--stream` interacts with everything so I'd like someone else to weigh in that may know more.
