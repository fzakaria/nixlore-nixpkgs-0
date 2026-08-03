From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dispatcharr: init at 0.28.2
Date: Mon, 03 Aug 2026 11:14:39 +0000
Message-ID: <548530.rc3703397720@nixpkgs.nixlore.dev>
In-Reply-To: <548530.rc3700572817@nixpkgs.nixlore.dev>
References: <548530@nixpkgs.nixlore.dev> <548530.rc3700572817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548530#discussion_r3703397720
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dispatcharr/package.nix b/pkgs/by-name/di/dispatcharr/package.nix
> @@ -0,0 +1,186 @@
> [...]
> +      .packages["node_modules/webworkify-webpack"] |= {
> +        version: "2.1.5",
> +        resolved: "https://registry.npmjs.org/webworkify-webpack/-/webworkify-webpack-2.1.5.tgz",
> +        integrity: "sha512-2akF8FIyUvbiBBdD+RoHpoTbHMQF2HwjcxfDvgztAX5YwbZNyrtfUMgvfgFVsgDhDPVTlkbb5vyasqDHfIDPQw==",
> +        license: "MIT"
> +      }
> +      | .packages["node_modules/mpegts.js"].dependencies["webworkify-webpack"] = "2.1.5"
> +    ' frontend/package-lock.json > frontend/package-lock.json.tmp

Improved the comment explaining why the patch is required (`fetchNpmDeps` cannot resolve GitHub shorthands). Also made `postPatch` robust for both the main derivation and the `fetchNpmDeps` context by auto-detecting whether the lockfile is at `frontend/package-lock.json` or `package-lock.json`. The version/integrity still need to be updated when upstream changes the dependency, which is now documented.
