From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pnpm_11: init at 11.1.0
Date: Wed, 29 Apr 2026 16:14:48 +0000
Message-ID: <505103.rc3162502523@nixpkgs.nixlore.dev>
In-Reply-To: <505103.patch.83ace87bc75e@nixpkgs.nixlore.dev>
References: <505103@nixpkgs.nixlore.dev> <505103.patch.83ace87bc75e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505103#discussion_r3162502523
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh b/pkgs/build-support/node/fetch-pnpm-deps/pnpm-config-hook.sh
> @@ -19,9 +19,12 @@ pnpmConfigHook() {
>  
>      # If the packageManager field in package.json is set to a different pnpm version than what is in nixpkgs,
>      # any pnpm command would fail in that directory, the following disables this
> -    pushd $HOME
> -    pnpm config set manage-package-manager-versions false
> -    popd
> +    export npm_config_manage_package_manager_versions=false
> +    export pnpm_config_manage_package_manager_versions=false

Seems like there is an interesting quirk with this approach.
When a package script calls pnpm like this:

```json

  ...
  "scripts": {
    "build:prod": "...",
    "build": "pnpm build:prod"
  },
  ...
```

and we run `pnpm build` in buildPhase with pnpm 10, for some reason it ignores this env var :/

Not sure if pnpm 11 also behaves this way.

I guess there is no way around detecting the pnpm version in use and changing this behavior depending on it.

I wish there was a way that avoids rebuilds but oh well :/
