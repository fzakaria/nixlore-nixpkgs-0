From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wrapGAppsHook: only wrap out/$outputBin by default
Date: Mon, 15 Jun 2026 16:34:14 +0000
Message-ID: <526688.rc3415040970@nixpkgs.nixlore.dev>
In-Reply-To: <526688.patch.e858e80fb18c@nixpkgs.nixlore.dev>
References: <526688@nixpkgs.nixlore.dev> <526688.patch.e858e80fb18c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526688#discussion_r3415040970
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh b/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh
> @@ -42,15 +42,34 @@ wrapGApp() {
>      wrapProgram "$program" "${gappsWrapperArgs[@]}" "$@"
>  }
>  
> +_wrapGAppsHookMayRunForOutput() {

This should take an argument rather than being dynamically scoped. Took me a moment to figure out what the heck it is doing;
```suggestion
_wrapGAppsHookMayRunForOutput() {
    local -r output="$1"
```
