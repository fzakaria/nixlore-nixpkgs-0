From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tdarr: init module
Date: Wed, 18 Mar 2026 20:49:27 +0000
Message-ID: <495417.rc2956169507@nixpkgs.nixlore.dev>
In-Reply-To: <495417.rc2881140793@nixpkgs.nixlore.dev>
References: <495417@nixpkgs.nixlore.dev> <495417.rc2881140793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495417#discussion_r2956169507
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tdarr/node.nix b/nixos/modules/services/misc/tdarr/node.nix
> @@ -0,0 +1,237 @@
> [...]
> +          Type = "simple";
> +          User = cfg.user;
> +          Group = cfg.group;
> +          ExecStartPre = pkgs.writeShellScript "tdarr-node-${nodeId}-pre" ''
> +            ${pkgs.coreutils}/bin/install -m 644 \
> +              ${nodeConfigFile} \
> +              ${toString nodeCfg.dataDir}/configs/Tdarr_Node_Config.json
> +          '';

is there a reason why this was marked as resolved, but not addressed?
