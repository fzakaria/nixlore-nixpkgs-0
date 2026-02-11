From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Wed, 11 Feb 2026 16:59:45 +0000
Message-ID: <487711.rc2794425398@nixpkgs.nixlore.dev>
In-Reply-To: <487711.patch.a84cf49a7a27@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev> <487711.patch.a84cf49a7a27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#discussion_r2794425398
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/hooks/electron-wrap-hook.sh b/pkgs/development/tools/electron/hooks/electron-wrap-hook.sh
> @@ -0,0 +1,76 @@
> [...]
> +
> +  # Check if electronWrapProgram is set, and use that unconditionally if so.
> +  if [[ -v electronWrapProgram ]]; then
> +    # User input
> +    cmdProgram="$electronWrapProgram"
> +  elif [[ -v NIX_MAIN_PROGRAM ]]; then
> +    # If not, check if meta.mainProgram has been set.
> +    cmdProgram="${!outputBin}/bin/$NIX_MAIN_PROGRAM"

You later install it to `"${!outputBin}/bin/${cmdProgram}"` which results in the `outputBin` being interpolated twice.

```suggestion
    cmdProgram="$NIX_MAIN_PROGRAM"
```
