From: "jbott" <jbott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-compose: fix loading buildx plugin
Date: Sun, 07 Dec 2025 22:46:34 +0000
Message-ID: <468812.rc2596667653@nixpkgs.nixlore.dev>
In-Reply-To: <468812.patch.af225d5d72bb@nixpkgs.nixlore.dev>
References: <468812@nixpkgs.nixlore.dev> <468812.patch.af225d5d72bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468812#discussion_r2596667653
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

I wasn't sure what the best way to do the patch to look at the env var was. This seemed to be the easiest single-line replacement that was unlikely to occur elsewhere in the file.

This is replacing the current line which loads the platform-specific list of paths here:
```
pluginDirs = append(pluginDirs, defaultSystemPluginDirs...)
```
https://github.com/docker/cli/blob/890dcca8776eaeb472d7c9842f326d8c25805f3d/cli-plugins/manager/manager.go#L50

Another thing that might make sense is patching the definition of the set of platform specific paths, but we'd need to replace multiple lines / add imports so I decided against that: https://github.com/docker/cli/blob/v29.1.2/cli-plugins/manager/manager_unix.go
