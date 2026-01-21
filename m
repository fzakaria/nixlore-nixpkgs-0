From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapQtAppsHook: wrap once per output instead of only the first output
Date: Wed, 21 Jan 2026 08:48:25 +0000
Message-ID: <481986.rc2711545014@nixpkgs.nixlore.dev>
In-Reply-To: <481986.rc2709036399@nixpkgs.nixlore.dev>
References: <481986@nixpkgs.nixlore.dev> <481986.rc2709036399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481986#discussion_r2711545014
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh b/pkgs/development/libraries/qt-5/hooks/wrap-qt-apps-hook.sh
> @@ -72,12 +74,16 @@ wrapQtAppsHook() {
> [...]
>  
> -    # guard against running multiple times (e.g. due to propagation)
> -    [ -z "$wrapQtAppsHookHasRun" ] || return 0
> -    wrapQtAppsHookHasRun=1
> +    local doneOutput
> +    for doneOutput in "${qtWrapperDoneForOuputs[@]}"; do
> +      if [ "$doneOutput" = "$prefix" ]; then
> +        return 0

You want to use `nixWarnLog` here, not just `echo`.
