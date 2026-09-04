From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/modular-services: reload/restart on `configData` change
Date: Fri, 04 Sep 2026 17:38:47 +0000
Message-ID: <518717.rc3936506064@nixpkgs.nixlore.dev>
In-Reply-To: <518717.patch.f0d89fefb628@nixpkgs.nixlore.dev>
References: <518717@nixpkgs.nixlore.dev> <518717.patch.f0d89fefb628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518717#discussion_r3936506064
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/service/systemd/system.nix b/nixos/modules/system/service/systemd/system.nix
> @@ -47,15 +47,60 @@ let
> [...]
> +        extra = lib.optional (unitType == "services" && unitName == "" && sources != [ ]) (
> +          { config, ... }:
> +          {
> +            # switch-to-configuration-ng does not fall back from reload to restart:
> +            # X-Reload-Triggers on a unit without ExecReload= causes activation to
> +            # exit with code 4. Use reloadTriggers only when ExecReload is declared.
> +            reloadTriggers = lib.mkIf (hasExecReload config) sources;
> +            restartTriggers = lib.mkIf (!hasExecReload config) sources;

It may support a `reloadSignal`, so I think you want like `supportsReloading` to be the deciding condition, but also see my other comment.
