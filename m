From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] navidromePlugins: refactor to add buildNavidromeRustPlugin; lyrics-plugin: init at 8.1.0
Date: Sun, 30 Aug 2026 15:13:10 +0000
Message-ID: <541813.rc3889731577@nixpkgs.nixlore.dev>
In-Reply-To: <541813.patch.07acb491aa2d@nixpkgs.nixlore.dev>
References: <541813@nixpkgs.nixlore.dev> <541813.patch.07acb491aa2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541813#discussion_r3889731577
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/navidrome.md b/nixos/modules/services/audio/navidrome.md
> @@ -0,0 +1,59 @@
> [...]
> +Navidrome supports externally created
> +[plugins](https://www.navidrome.org/docs/usage/features/plugins/). Some of these
> +already exist in Nixpkgs and builders exist for Rust (`pkgs.buildNavidromeRustPlugin`) and Go (`pkgs.buildNavidromeGoPlugin`). Plugins are compiled to WASM so you must reference them using `pkgsCross` instead of directly from `pkgs`, like so: `pkgs.pkgsCross.wasi32.navidromePlugins.<name>`. An example of adding plugins to a Navidrome configuration is as follows:
> +```nix
> +{
> +  services.navidrome = {
> +    enable = true;
> +    plugins = with pkgs.pkgsCross.wasi32.navidromePlugins; [

And here.
