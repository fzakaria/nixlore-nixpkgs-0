From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapGAppsHook: prepare for structuredAttrs
Date: Mon, 18 May 2026 13:36:03 +0000
Message-ID: <511330.rc3259318959@nixpkgs.nixlore.dev>
In-Reply-To: <511330.rc3259005286@nixpkgs.nixlore.dev>
References: <511330@nixpkgs.nixlore.dev> <511330.rc3259005286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511330#discussion_r3259318959
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh b/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh
> @@ -42,11 +42,13 @@ wrapGApp() {
> [...]
>  # Note: $gappsWrapperArgs still gets defined even if ${dontWrapGApps-} is set.
>  wrapGAppsHook() {
> -    # guard against running multiple times (e.g. due to propagation)
> -    [ -z "$wrapGAppsHookHasRun" ] || return 0
> -    wrapGAppsHookHasRun=1
> +    # guard against running multiple times for the same output (e.g. due to propagation)
> +    [ "${wrapGAppsHookHasRunForOutput[$output]:-}" = 1 ] && return 0
> +    wrapGAppsHookHasRunForOutput["$output"]=1

Fair point - done.

My usual shellcheck settings are very strict, so for nixpkgs shell code it makes everything light up like a christmas tree, hiding this sort of stuff :(
