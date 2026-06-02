From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpmBuildHook: init and migrate some packages
Date: Tue, 02 Jun 2026 17:10:08 +0000
Message-ID: <487046.rc3343061302@nixpkgs.nixlore.dev>
In-Reply-To: <487046.patch.93f0ac6a3b49@nixpkgs.nixlore.dev>
References: <487046@nixpkgs.nixlore.dev> <487046.patch.93f0ac6a3b49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487046#discussion_r3343061302
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pn/pnpmBuildHook/pnpm-build-hook.sh b/pkgs/by-name/pn/pnpmBuildHook/pnpm-build-hook.sh
> @@ -0,0 +1,52 @@
> +# shellcheck shell=bash
> +
> +pnpmBuildHook() {
> +    echo "Executing pnpmBuildHook"
> +
> +    if [[ $pnpmRoot ]]; then

 The hook references `$pnpmRoot` and `$pnpmBuildScript` without the `${var-}` default pattern. This will crash under `set -u`:                                                                        

```suggestion
    if [[ -n "${pnpmRoot-}" ]]; then
```
