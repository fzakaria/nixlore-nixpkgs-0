From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] headlamp, headlamp-server, headlamp-frontend: init at 0.41.0
Date: Thu, 16 Apr 2026 23:35:25 +0000
Message-ID: <504779.rc3096993061@nixpkgs.nixlore.dev>
In-Reply-To: <504779.patch.3711f251d961@nixpkgs.nixlore.dev>
References: <504779@nixpkgs.nixlore.dev> <504779.patch.3711f251d961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504779#discussion_r3096993061
X-GitHub-Login: SuperSandro2000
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

Can't we build this in the current directory?
