From: "dav-wolff" <dav-wolff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/immich: add machine-learning acceleration options
Date: Mon, 01 Jun 2026 15:49:58 +0000
Message-ID: <516980.rc3335427140@nixpkgs.nixlore.dev>
In-Reply-To: <516980.patch.de8d44337397@nixpkgs.nixlore.dev>
References: <516980@nixpkgs.nixlore.dev> <516980.patch.de8d44337397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516980#discussion_r3335427140
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -53,6 +53,23 @@ let
>  
>    postgresqlPackage =
>      if cfg.database.enable then config.services.postgresql.package else pkgs.postgresql;
> +
> +  machineLearningPackage =
> +    if cfg.machine-learning.acceleration != null then
> +      cfg.package.machine-learning.override {
> +        python3 = pkgs.python3.override {

```suggestion
      cfg.package.machine-learning.override (prevArgs: {
        python3 = prevArgs.python3.override {
```

Could you get the python package from prevArgs? That way you don't override the user's changes if they changed it in an overlay.
