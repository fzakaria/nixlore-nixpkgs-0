From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] treewide: make LOVE games support darwin or fixed on darwin
Date: Mon, 23 Mar 2026 06:27:27 +0000
Message-ID: <501873.rc2973124204@nixpkgs.nixlore.dev>
In-Reply-To: <501873.rc2971121481@nixpkgs.nixlore.dev>
References: <501873@nixpkgs.nixlore.dev> <501873.rc2971121481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501873#discussion_r2973124204
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_9/_90secondportraits/package.nix b/pkgs/by-name/_9/_90secondportraits/package.nix
> @@ -70,15 +70,15 @@ stdenv.mkDerivation rec {
> [...]
>      runHook postInstall
>    '';
>  
>    meta = {
>      description = "Silly speed painting game";
>      mainProgram = "90secondportraits";
> -    platforms = lib.platforms.linux;
> +    platforms = lib.platforms.all;

As a person reviewing PRs and sometimes fixing things for ZHF at release time: the clear labelling matters. If something's marked as `all` or `unix` and doesn't build for darwin - it may make me dig into what's going wrong here. Now that these projects build for Darwin, it may cause a similar question for people on BSDs. Your job when labelling a platform is to make it both correct and not confusing to others. In that way, inheriting love's platform is better, because it improves maintainers' lives and saves them time. (Also potentially useful to users who search for the package to see if it will work on their system - explicitly saying "all" here will confuse them if they're on non-love platform)
