From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] navidromePlugins: refactor to add buildNavidromeRustPlugin; lyrics-plugin: init at 8.1.0
Date: Sun, 30 Aug 2026 18:38:04 +0000
Message-ID: <541813.rc3890200967@nixpkgs.nixlore.dev>
In-Reply-To: <541813.rc3889732497@nixpkgs.nixlore.dev>
References: <541813@nixpkgs.nixlore.dev> <541813.rc3889732497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541813#discussion_r3890200967
X-GitHub-Login: mweinelt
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

Just accept `pkgsCross` as a function argument. No idea where it comes from, but it obviously is part of `pkgs`, but no idea why you would use that indirection when it is available like that.
