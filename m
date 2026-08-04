From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dispatcharr: init at 0.28.2
Date: Tue, 04 Aug 2026 08:25:17 +0000
Message-ID: <548530.rc3710677475@nixpkgs.nixlore.dev>
In-Reply-To: <548530.rc3708409764@nixpkgs.nixlore.dev>
References: <548530@nixpkgs.nixlore.dev> <548530.rc3708409764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548530#discussion_r3710677475
X-GitHub-Login: staticdev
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

@diogotcorreia here I had to replace the npm registry tarball with https://codeload.github.com/xqq/webworkify-webpack/tar.gz/24d1e719b4a6cac37a518b2bb10fe124527ef4ef and the matching SRI integrity.

I tried using `forceGitDeps = true;`. `fetchNpmDeps` succeeded, but the subsequent npm ci failed with:
`npm error command bash -c $prefetchNpmDeps --fixup-lockfile package-lock.json || [ -n "$forceGitDeps" ]
npm error Error: No such file or directory (os error 2)` I think now everything should be correct at least.
