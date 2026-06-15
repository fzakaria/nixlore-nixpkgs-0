From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wrapGAppsHook: only wrap out/$outputBin by default
Date: Mon, 15 Jun 2026 16:53:48 +0000
Message-ID: <526688.rc3415147821@nixpkgs.nixlore.dev>
In-Reply-To: <526688.rc3415040970@nixpkgs.nixlore.dev>
References: <526688@nixpkgs.nixlore.dev> <526688.rc3415040970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526688#discussion_r3415147821
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh b/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh
> @@ -42,15 +42,34 @@ wrapGApp() {
>      wrapProgram "$program" "${gappsWrapperArgs[@]}" "$@"
>  }
>  
> +_wrapGAppsHookMayRunForOutput() {

Done. Also added a comment to reduce confusion about where the `$output` in `wrapGAppsHook` comes from (and it is passed to `_wrapGAppsHookMayRunForOutput` now).
