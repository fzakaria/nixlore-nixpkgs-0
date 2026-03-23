From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] treewide: make LOVE games support darwin or fixed on darwin
Date: Mon, 23 Mar 2026 05:33:54 +0000
Message-ID: <501873.rc2972961960@nixpkgs.nixlore.dev>
In-Reply-To: <501873.rc2971121481@nixpkgs.nixlore.dev>
References: <501873@nixpkgs.nixlore.dev> <501873.rc2971121481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501873#discussion_r2972961960
X-GitHub-Login: UlyssesZh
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

> Why would it not change the outcome if the `some-dependency` varies?

Of course it does not change the outcome. In the end, the platforms supported by the package is its `meta.platforms` intersecting with `meta.platforms` of its dependencies. The `meta.platforms` of any one of the dependencies is a superset of the intersection of `meta.platforms` of all the dependencies. Putting it simply, whether $A=B$ or $A=C$ does not change $A\cap B\cap C$.

> In any case I think we are in agreement that this can be changed to love's platforms?

I agree that this **can** be changed to `love.meta.platforms`, but I am still not sure whether it is **better** to be changed to `love.meta.platforms`.
