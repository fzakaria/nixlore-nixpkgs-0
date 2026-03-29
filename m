From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] headlamp, headlamp-server, headlamp-frontend: init at 0.41.0
Date: Sun, 29 Mar 2026 19:03:13 +0000
Message-ID: <504779.rc3006631677@nixpkgs.nixlore.dev>
In-Reply-To: <504779.patch.3711f251d961@nixpkgs.nixlore.dev>
References: <504779@nixpkgs.nixlore.dev> <504779.patch.3711f251d961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504779#discussion_r3006631677
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/headlamp/package.nix b/pkgs/by-name/he/headlamp/package.nix
> @@ -0,0 +1,221 @@
> [...]
> +      cp package.json $out/lib/headlamp/app/
> +      cp build/main.js build/preload.js $out/lib/headlamp/app/build/
> +
> +      # Production dependencies
> +      mkdir -p prod_deps
> +      cp package.json package-lock.json prod_deps/
> +      cd prod_deps
> +      npm install --omit=dev --ignore-scripts

For reproducible builds, prefer `npm ci` over `npm install` when a lockfile is present. Using `npm install` may update the lockfile / resolution and can behave differently across npm versions; `npm ci --omit=dev --ignore-scripts` keeps the dependency set pinned to `package-lock.json`.
```suggestion
      npm ci --omit=dev --ignore-scripts
```
