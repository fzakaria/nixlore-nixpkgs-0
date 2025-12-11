From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-compose: fix loading buildx plugin
Date: Thu, 11 Dec 2025 12:41:43 +0000
Message-ID: <468812.rc2610441951@nixpkgs.nixlore.dev>
In-Reply-To: <468812.rc2596667653@nixpkgs.nixlore.dev>
References: <468812@nixpkgs.nixlore.dev> <468812.rc2596667653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468812#discussion_r2610441951
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -294,10 +293,8 @@ let
> [...]
>            patchShebangs man scripts/build/
>            substituteInPlace ./scripts/build/.variables --replace-fail "set -eu" ""
> -        ''
> -        + lib.optionalString (plugins != [ ]) ''
> -          substituteInPlace ./cli-plugins/manager/manager_unix.go --replace-fail /usr/libexec/docker/cli-plugins \
> -              "${pluginsRef}/libexec/docker/cli-plugins"
> +          substituteInPlace ./cli-plugins/manager/manager.go --replace-fail 'defaultSystemPluginDirs...' \
> +            'strings.Split(os.Getenv("DOCKER_CLI_PLUGIN_DIRS"), string(os.PathListSeparator))...'

If you are unsure, we could always use a patch which might be preferable here. Then we can also a stdlib import with ease.
