From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pnpmBuildHook: Fix pnpmFlags location, clarify argument segmentation
Date: Mon, 10 Aug 2026 18:29:12 +0000
Message-ID: <550875.rc3752277850@nixpkgs.nixlore.dev>
In-Reply-To: <550875.patch.f4716ca6b5bf@nixpkgs.nixlore.dev>
References: <550875@nixpkgs.nixlore.dev> <550875.patch.f4716ca6b5bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550875#discussion_r3752277850
X-GitHub-Login: thunze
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

We could probably also pass `--stream` unconditionally. Might help with log readability in case someone runs package scripts in multiple workspaces by passing `--recursive` to pnpm via `pnpmFlags` instead of setting `pnpmWorkspaces` or something like that. Definitely an edge case though, nothing blocking.
