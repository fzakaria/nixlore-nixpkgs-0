From: "jjwatt" <jjwatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deps-fnl: fix interpreter execution path
Date: Thu, 21 May 2026 18:30:21 +0000
Message-ID: <522737.rc3283484256@nixpkgs.nixlore.dev>
In-Reply-To: <522737.rc3283366342@nixpkgs.nixlore.dev>
References: <522737@nixpkgs.nixlore.dev> <522737.rc3283366342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522737#discussion_r3283484256
X-GitHub-Login: jjwatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deps-fnl/package.nix b/pkgs/by-name/de/deps-fnl/package.nix
> @@ -16,18 +17,18 @@ stdenv.mkDerivation rec {
> [...]
>      mkdir -p $out/bin
> -    # deps requires argv0 to be fennel as an executable lua script
> -    # skipping the luarocks wrapper is fine here
> -    fennelLua=$(echo ${luaPackages.fennel}/fennel*/fennel/*/bin/fennel)
> -    substitute deps $out/bin/deps \
> -      --replace-fail '#!/usr/bin/env fennel' "#!$fennelLua"
> -    chmod +x $out/bin/deps
> +    cp deps $out/bin/.deps-wrapped

I think I see what you mean. PTAL.
