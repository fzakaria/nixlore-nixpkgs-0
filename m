From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] treewide: make LOVE games support darwin or fixed on darwin
Date: Mon, 23 Mar 2026 05:15:30 +0000
Message-ID: <501873.rc2972910384@nixpkgs.nixlore.dev>
In-Reply-To: <501873.rc2971121481@nixpkgs.nixlore.dev>
References: <501873@nixpkgs.nixlore.dev> <501873.rc2971121481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501873#discussion_r2972910384
X-GitHub-Login: phanirithvij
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

Why would it not change the outcome if the `some-dependency` varies?

In love2d and electron's case they are indeed the most important and arguably the only thing that matters. But it could be possible you have two things that matter, maybe go and electron. (in that case electron still the deciding factor because go supports a ton of platfoms) but

From looking at the uses of `intersectLists` in nixpkgs, I can't find many such cases which require multiple equally important runtime dependencies, for eg. pkgs/by-name/gr/gren/package.nix. has `lib.intersectLists haskellPackages.ghc.meta.platforms nodejs.meta.platforms;`.

If this package hypothetically also was an electron application and had some lua dependency then it makes sense to not think about how to find out the exact platforms it supports and stick `platforms.all` on it. Which would still be the easy to "implement" solution. (setting platforms.all would always be the easy to implement way to skip finding the real supported `platforms` value)
