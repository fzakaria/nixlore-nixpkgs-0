From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dispatcharr: init at 0.28.2
Date: Mon, 03 Aug 2026 23:39:42 +0000
Message-ID: <548530.rc3708409764@nixpkgs.nixlore.dev>
In-Reply-To: <548530.patch.9e7704c023fe@nixpkgs.nixlore.dev>
References: <548530@nixpkgs.nixlore.dev> <548530.patch.9e7704c023fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548530#discussion_r3708409764
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dispatcharr/package.nix b/pkgs/by-name/di/dispatcharr/package.nix
> @@ -0,0 +1,193 @@
> [...]
> +    if [ ! -f "$lockfile" ]; then
> +      lockfile=package-lock.json
> +    fi
> +    ${lib.getExe jq} '
> +      .packages["node_modules/webworkify-webpack"] |= {
> +        version: "2.1.5",
> +        resolved: "https://registry.npmjs.org/webworkify-webpack/-/webworkify-webpack-2.1.5.tgz",
> +        integrity: "sha512-2akF8FIyUvbiBBdD+RoHpoTbHMQF2HwjcxfDvgztAX5YwbZNyrtfUMgvfgFVsgDhDPVTlkbb5vyasqDHfIDPQw==",

This is not the same package upstream uses. Upstream uses https://github.com/xqq/webworkify-webpack while this is https://github.com/borisirota/webworkify-webpack

I would say we should just use `forceGitDeps = true;` in `prefetchNpmDeps` like the error message suggests, but I tried locally and I'm getting another error afterwards. Perhaps you can figure it out?
