From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] treewide: make LOVE games support darwin or fixed on darwin
Date: Sun, 22 Mar 2026 09:22:30 +0000
Message-ID: <501873.rc2971297189@nixpkgs.nixlore.dev>
In-Reply-To: <501873.rc2971121481@nixpkgs.nixlore.dev>
References: <501873@nixpkgs.nixlore.dev> <501873.rc2971121481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501873#discussion_r2971297189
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

Makes sense in cases where there's lots of runtime dependencies that have different supported platforms, where it's easier to set it to all platforms and let `buildInputs` fail. 

But in this case for all these packages they only dependend on love so I'd go with what is easy to understand rather than easy to implement.
