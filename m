From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] navidromePlugins: refactor to add buildNavidromeRustPlugin; lyrics-plugin: init at 8.1.0
Date: Sun, 30 Aug 2026 15:11:47 +0000
Message-ID: <541813.rc3889728388@nixpkgs.nixlore.dev>
In-Reply-To: <541813.patch.07acb491aa2d@nixpkgs.nixlore.dev>
References: <541813@nixpkgs.nixlore.dev> <541813.patch.07acb491aa2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541813#discussion_r3889728388
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
> @@ -45,7 +45,7 @@ in
>          default = [ ];
>          description = "List of Navidrome plugins";
>          example = literalExpression ''
> -          with pkgs.navidromePlugins; [
> +          with pkgs.pkgsCross.wasi32.navidromePlugins; [

```suggestion
          with pkgsCross.wasi32.navidromePlugins; [
```

drop the indirection
