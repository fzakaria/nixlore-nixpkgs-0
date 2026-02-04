From: "vicgeentor" <vicgeentor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdarr: init at 2.58.02
Date: Wed, 04 Feb 2026 15:34:04 +0000
Message-ID: <482166.rc2764622050@nixpkgs.nixlore.dev>
In-Reply-To: <482166.r3751751677@nixpkgs.nixlore.dev>
References: <482166@nixpkgs.nixlore.dev> <482166.r3751751677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482166#discussion_r2764622050
X-GitHub-Login: vicgeentor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tdarr.nix b/nixos/modules/services/misc/tdarr.nix
> @@ -0,0 +1,411 @@
> [...]
> +            Group = cfg.group;
> +            ExecStartPre = pkgs.writeShellScript "tdarr-node-${nodeId}-pre" ''
> +              ${pkgs.coreutils}/bin/install -m 644 ${pkgs.writeText "Tdarr_Node_Config_${nodeId}.json" (builtins.toJSON (mkNodeConfig nodeId nodeCfg))} ${toString nodeCfg.dataDir}/configs/Tdarr_Node_Config.json
> +            '';
> +            ExecStart = "${cfg.package}/bin/tdarr-node";
> +            # ReadWritePaths = [ cfg.dataDir ];
> +            Restart = "on-failure";
> +          };

```suggestion
          };
          environment = {
            transcodegpuWorkers = "${nodeCfg.workers.transcodeGPU}";
            transcodecpuWorkers = "${nodeCfg.workers.transcodeCPU}";
            healthcheckgpuWorkers = "${nodeCfg.workers.healthcheckGPU}";
            healthcheckcpuWorkers = "${nodeCfg.workers.healthcheckCPU}";
          };
```

Note the string interpolation in the values of the variables. This is required.
