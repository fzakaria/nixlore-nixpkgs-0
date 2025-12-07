From: "jbott" <jbott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-compose: fix loading buildx plugin
Date: Sun, 07 Dec 2025 23:02:56 +0000
Message-ID: <468812.rc2596681108@nixpkgs.nixlore.dev>
In-Reply-To: <468812.rc2596667653@nixpkgs.nixlore.dev>
References: <468812@nixpkgs.nixlore.dev> <468812.rc2596667653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468812#discussion_r2596681108
X-GitHub-Login: jbott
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

Ah also, I tried using PATH rather than a new env var, but can cause docker info to print warnings because it will exec all binaries that start with `docker-` and expects them to be plugins.
