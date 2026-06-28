From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tdarr: add missing options, fix major propagation bug
Date: Sun, 28 Jun 2026 16:27:15 +0000
Message-ID: <506201.rc3488181520@nixpkgs.nixlore.dev>
In-Reply-To: <506201.patch.8c66bf04962d@nixpkgs.nixlore.dev>
References: <506201@nixpkgs.nixlore.dev> <506201.patch.8c66bf04962d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506201#discussion_r3488181520
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tdarr/node.nix b/nixos/modules/services/misc/tdarr/node.nix
> @@ -10,10 +10,33 @@ let
> [...]
> +    text = builtins.readFile ./apply-node-db-config.sh;
> +  };
>    nodeConfigFiles = lib.mapAttrs (
>      nodeId: nodeCfg:
>      pkgs.writeText "Tdarr_Node_Config_${nodeId}.json" (
> -      builtins.toJSON { pathTranslators = nodeCfg.pathTranslators; }
> +      builtins.toJSON {
> +        nodeName = nodeCfg.name;

Can we dedupe this list of settings with the one below?
