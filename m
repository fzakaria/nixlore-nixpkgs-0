From: "xoddiel" <xoddiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luacov: fix HTML report generation
Date: Sat, 29 Nov 2025 03:49:28 +0000
Message-ID: <466150.rc2572781670@nixpkgs.nixlore.dev>
In-Reply-To: <466150.rc2572777107@nixpkgs.nixlore.dev>
References: <466150@nixpkgs.nixlore.dev> <466150.rc2572777107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466150#discussion_r2572781670
X-GitHub-Login: xoddiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -491,6 +491,17 @@ in
> [...]
> +  luacov = prev.luacov.overrideAttrs (oa: {
> +    installPhase = ''
> +      ${oa.installPhase}
> +      mv src/luacov/reporter/html/static $out/share/lua/${lua.luaversion}/luacov/reporter/html/static
> +    '';
> +
> +    patches = [
> +      ./luacov.patch

Ah yeah, that's the other way to do it. I was trying to keep the final trees looking the same, but if this would be the preferred solution (instead of a patch) I'm happy to amend.
