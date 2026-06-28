From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] watt: init at 1.2.0
Date: Sun, 28 Jun 2026 15:58:46 +0000
Message-ID: <530895.rc3488146219@nixpkgs.nixlore.dev>
In-Reply-To: <530895.patch.451d7918ff45@nixpkgs.nixlore.dev>
References: <530895@nixpkgs.nixlore.dev> <530895.patch.451d7918ff45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530895#discussion_r3488146219
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/watt.nix b/nixos/modules/services/hardware/watt.nix
> @@ -0,0 +1,98 @@
> [...]
> +        "auto-cpufreq.service"
> +        "power-profiles-daemon.service"
> +        "tlp.service"
> +        "cpupower-gui.service"
> +        "thermald.service"
> +      ];
> +      serviceConfig = {
> +        Environment = optional (cfg.settings != { }) [ "WATT_CONFIG=${cfgFile}" ];

```suggestion
```
I think it could be confusing if the cli might take other values than the daemon when not being restarted or something.
