From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: add support for `npm-shrinkwrap.json`
Date: Mon, 22 Sep 2025 15:08:22 +0000
Message-ID: <443832.rc2368912574@nixpkgs.nixlore.dev>
In-Reply-To: <443832.rc2368151319@nixpkgs.nixlore.dev>
References: <443832@nixpkgs.nixlore.dev> <443832.rc2368151319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443832#discussion_r2368912574
X-GitHub-Login: aduh95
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

Do you see a way for us to set `srcLockfile` to the correct path without the "Nix translation to Bash" if that's what bugs you with the current change?
tbh the current workaround feels like a hack; on the other hand, fixing the behavior of `buildNpmPackage` to align with npm seems a better approach to me – albeit I doubt we would see any difference in practice between the two approaches, so I don't mind taking your suggestion if that's the only way forward, just trying to see if we can find a middle ground.
