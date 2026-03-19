From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tdarr: init module
Date: Thu, 19 Mar 2026 05:52:58 +0000
Message-ID: <495417.rc2958025047@nixpkgs.nixlore.dev>
In-Reply-To: <495417.rc2881140793@nixpkgs.nixlore.dev>
References: <495417@nixpkgs.nixlore.dev> <495417.rc2881140793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495417#discussion_r2958025047
X-GitHub-Login: Mistyttm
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

Turns out the reason I must have not done this previously is my test was configured wrong. I've properly adjusted the test again to actually test the API instead of reading the JSON in order to confirm that everythng is working as intended. So yeah, moved it into tmpfiles not ExecPreStart now
