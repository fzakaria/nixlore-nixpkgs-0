From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/immich: add machine-learning acceleration options
Date: Thu, 08 Oct 2026 08:55:59 +0000
Message-ID: <516980.rc4216944099@nixpkgs.nixlore.dev>
In-Reply-To: <516980.rc3335427140@nixpkgs.nixlore.dev>
References: <516980@nixpkgs.nixlore.dev> <516980.rc3335427140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516980#discussion_r4216944099
X-GitHub-Login: caniko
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

The published head `31ce8e72a9a58bd98dc1459028f9c6bbc8e8b55c` now uses `prevArgs.python3` and composes `prevPythonArgs.packageOverrides` with `lib.composeExtensions`. The nested ONNX overrides also retain the existing binding and C++ package arguments. I am retaining this in the upstream refresh; executable overlay checks and fresh VM qualification are still pending.
