From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] headlamp, headlamp-server, headlamp-frontend: init at 0.41.0
Date: Fri, 01 May 2026 20:44:00 +0000
Message-ID: <504779.rc3175141738@nixpkgs.nixlore.dev>
In-Reply-To: <504779.patch.3711f251d961@nixpkgs.nixlore.dev>
References: <504779@nixpkgs.nixlore.dev> <504779.patch.3711f251d961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504779#discussion_r3175141738
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/headlamp/package.nix b/pkgs/by-name/he/headlamp/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +    runHook preInstall
> +
> +    # Electron app
> +    install -Dt $out/lib/headlamp/app package.json
> +    install -Dt $out/lib/headlamp/app/build build/main.js build/preload.js
> +
> +    # Production dependencies
> +    npm ci --omit=dev --ignore-scripts

This derivation runs `npm ci` again in `installPhase` after `buildNpmPackage` already installed deps during `npmConfigHook`. Re-running `npm ci` roughly doubles dependency install time. Consider pruning devDependencies instead (e.g. `npm prune --omit=dev`) after the build, so you keep the already-installed tree and reduce build time.
