From: "emily-lavender" <emily-lavender@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deps-fnl: init at 0.2.5
Date: Wed, 04 Feb 2026 03:19:18 +0000
Message-ID: <484809.rc2761977133@nixpkgs.nixlore.dev>
In-Reply-To: <484809.rc2761215045@nixpkgs.nixlore.dev>
References: <484809@nixpkgs.nixlore.dev> <484809.rc2761215045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484809#discussion_r2761977133
X-GitHub-Login: emily-lavender
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deps-fnl/package.nix b/pkgs/by-name/de/deps-fnl/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    # deps requires argv0 to be fennel as an executable lua script
> +    # skipping the luarocks wrapper is fine here
> +    substitute deps $out/bin/deps \
> +      --replace-fail '#!/usr/bin/env fennel' '#!${luaPackages.fennel}/fennel*/fennel/*/bin/fennel'
> +    chmod +x $out/bin/deps

Since it's using a shebang, setting argv0 via makeWrapper would get overridden by the shebang anyway. Deps executes its own argv0 as a lua script in order to run fennel, so it needs to point to this exact location.
