From: "vicgeentor" <vicgeentor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdarr: init at 2.58.02
Date: Wed, 04 Feb 2026 15:33:00 +0000
Message-ID: <482166.rc2764617387@nixpkgs.nixlore.dev>
In-Reply-To: <482166.r3751751677@nixpkgs.nixlore.dev>
References: <482166@nixpkgs.nixlore.dev> <482166.r3751751677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482166#discussion_r2764617387
X-GitHub-Login: vicgeentor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tdarr.nix b/nixos/modules/services/misc/tdarr.nix
> @@ -0,0 +1,411 @@
> [...]
> +      apiKey = nodeApiKey;
> +      maxLogSizeMB = nodeCfg.maxLogSizeMB;
> +      pollInterval = nodeCfg.pollInterval;
> +      startPaused = nodeCfg.startPaused;
> +      transcodegpuWorkers = nodeCfg.workers.transcodeGPU;
> +      transcodecpuWorkers = nodeCfg.workers.transcodeCPU;
> +      healthcheckgpuWorkers = nodeCfg.workers.healthcheckGPU;
> +      healthcheckcpuWorkers = nodeCfg.workers.healthcheckCPU;

```suggestion
```

The Tdarr docs specify that these configuration variables can only be set through environmental variables: https://docs.tdarr.io/docs/installation/variables#worker-configuration-environment-variables-only.

So you would probably have to do something like this in the systemd services of the module. I provided some code that might fix this below.
