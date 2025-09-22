From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: add support for `npm-shrinkwrap.json`
Date: Mon, 22 Sep 2025 15:16:16 +0000
Message-ID: <443832.rc2368949980@nixpkgs.nixlore.dev>
In-Reply-To: <443832.rc2368151319@nixpkgs.nixlore.dev>
References: <443832@nixpkgs.nixlore.dev> <443832.rc2368151319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443832#discussion_r2368949980
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
> @@ -29,7 +37,7 @@ npmConfigHook() {
>      fi
>  
>      local -r cacheLockfile="$npmDeps/package-lock.json"
> -    local -r srcLockfile="$PWD/package-lock.json"
> +    local -r srcLockfile="$(ifFileExists "$PWD/npm-shrinkwrap.json" "$PWD/package-lock.json")"

OK so maybe:

```suggestion
    if [[ -f npm-shrinkwrap.json ]]; then
        local -r srcLockfile="$PWD/npm-shrinkwrap.json"
    else
        local -r srcLockfile="$PWD/package-lock.json"
    fi
```
