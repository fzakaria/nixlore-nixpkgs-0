From: "sollniss" <sollniss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Gnustep: drop toolchain closure
Date: Fri, 04 Sep 2026 02:05:07 +0000
Message-ID: <559551.rc3930267574@nixpkgs.nixlore.dev>
In-Reply-To: <559551.rc3928598593@nixpkgs.nixlore.dev>
References: <559551@nixpkgs.nixlore.dev> <559551.rc3928598593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559551#discussion_r3930267574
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

This is indeed a special case in [[:
```console
$ p=/no/such/dir; for e in "$p" "$p/bin" "${p}X"; do [[ "$e" == "$p" || "$e" == "$p"/* ]] && echo "yes  $e" || echo "no   $e"; done
yes  /no/such/dir
yes  /no/such/dir/bin
no   /no/such/dirX
```
I'd probably still be in favor of your regex, just for clarity. Want me to apply the fix?
