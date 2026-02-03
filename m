From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deps-fnl: init at 0.2.5
Date: Tue, 03 Feb 2026 22:11:52 +0000
Message-ID: <484809.rc2761215045@nixpkgs.nixlore.dev>
In-Reply-To: <484809.patch.492dc3645108@nixpkgs.nixlore.dev>
References: <484809@nixpkgs.nixlore.dev> <484809.patch.492dc3645108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484809#discussion_r2761215045
X-GitHub-Login: SuperSandro2000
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

Do we maybe want to use makeWrapper here?
