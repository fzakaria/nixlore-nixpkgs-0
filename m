From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] navidromePlugins: refactor to add buildNavidromeRustPlugin; lyrics-plugin: init at 8.1.0
Date: Sun, 30 Aug 2026 17:32:01 +0000
Message-ID: <541813.rc3890049499@nixpkgs.nixlore.dev>
In-Reply-To: <541813.rc3889732497@nixpkgs.nixlore.dev>
References: <541813@nixpkgs.nixlore.dev> <541813.rc3889732497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541813#discussion_r3890049499
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/navidrome.nix b/nixos/tests/navidrome.nix
> @@ -7,9 +7,18 @@
>      {
>        services.navidrome = {
>          enable = true;
> -        plugins = with pkgs.navidromePlugins; [
> +        plugins = with pkgs.pkgsCross.wasi32.navidromePlugins; [

I'm having a hard time figuring out how/where pkgsCross comes from here if it's not from pkgs. Both the root function definition (where `pkgs` comes from now) and the `nodes.machine` function don't provide `pkgsCross`. Could you help me understand, is there another place that it would come from?
