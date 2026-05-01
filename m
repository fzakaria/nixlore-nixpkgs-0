From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] headlamp, headlamp-server, headlamp-frontend: init at 0.41.0
Date: Fri, 01 May 2026 18:14:48 +0000
Message-ID: <504779.rc3174523129@nixpkgs.nixlore.dev>
In-Reply-To: <504779.rc3096993061@nixpkgs.nixlore.dev>
References: <504779@nixpkgs.nixlore.dev> <504779.rc3096993061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504779#discussion_r3174523129
X-GitHub-Login: Scrumplex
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

In my testing, `npm ci --omit=dev` does clean up an existing `node_modules` dir. So this should work here, too.
