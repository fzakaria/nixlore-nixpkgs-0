From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] headlamp, headlamp-server, headlamp-frontend: init at 0.41.0
Date: Thu, 16 Apr 2026 23:59:16 +0000
Message-ID: <504779.rc3097082758@nixpkgs.nixlore.dev>
In-Reply-To: <504779.rc3096993061@nixpkgs.nixlore.dev>
References: <504779@nixpkgs.nixlore.dev> <504779.rc3096993061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504779#discussion_r3097082758
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/headlamp/package.nix b/pkgs/by-name/he/headlamp/package.nix
> @@ -0,0 +1,224 @@
> [...]
> +      # Production dependencies
> +      mkdir -p prod_deps
> +      cp package.json package-lock.json prod_deps/
> +      cd prod_deps
> +      npm ci --omit=dev --ignore-scripts
> +      rm -rf node_modules/.bin
> +      cd ..
> +      cp -r prod_deps/node_modules $out/lib/headlamp/app/

The idea was to run run npm ci --omit=dev in a clean directory to get only production dependencies, but I think we can do that in the current directory without issues. Let me edit this.
