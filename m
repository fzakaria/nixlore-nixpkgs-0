From: "sollniss" <sollniss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Gnustep: drop toolchain closure
Date: Fri, 04 Sep 2026 15:11:23 +0000
Message-ID: <559551.rc3935338439@nixpkgs.nixlore.dev>
In-Reply-To: <559551.rc3928598593@nixpkgs.nixlore.dev>
References: <559551@nixpkgs.nixlore.dev> <559551.rc3928598593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559551#discussion_r3935338439
X-GitHub-Login: sollniss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wr/wrapGNUstepAppsHook/wrapGNUstepAppsHook.sh b/pkgs/by-name/wr/wrapGNUstepAppsHook/wrapGNUstepAppsHook.sh
> @@ -38,30 +41,59 @@ if [[ -z "${__nix_wrapGNUstepAppsHook-}" ]]; then
> [...]
> +            local -n pathsRef="$1"
> +            local -a kept=()
> +            local entry prefix
> +            local IFS=:
> +
> +            for entry in ${pathsRef-}; do
> +                for prefix in "${gnustepRuntimePrefixes[@]}"; do
> +                    if [[ "$entry" == "$prefix" || "$entry" == "$prefix"/* ]]; then

Changed it to the regex.
