From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] github-desktop: 3.4.13 -> 3.5.7, package from source, add dtomvan as a maintainer
Date: Sun, 27 Jul 2025 01:59:29 +0000
Message-ID: <428742.rc2233591979@nixpkgs.nixlore.dev>
In-Reply-To: <428742.patch.93a1818f1be1@nixpkgs.nixlore.dev>
References: <428742@nixpkgs.nixlore.dev> <428742.patch.93a1818f1be1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428742#discussion_r2233591979
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-desktop/package.nix b/pkgs/by-name/gi/github-desktop/package.nix
> @@ -91,6 +96,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> +    # This is insanely hacky, I don't even really understand why this has to be
> +    # the way it is...
> +    pushd app/node_modules/desktop-notifications
> +    yarnOfflineCache="$cacheDesktopNotifications" yarnConfigHook
> +    npm_config_nodedir="${nodejs}" yarn --offline install
> +    popd
> +

Uhh, I think the way I did it before the version bump would also work just fine... Going to bed first 😅
