From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] framework-control: init at 0.5.2
Date: Wed, 25 Mar 2026 23:28:25 +0000
Message-ID: <499988.rc2991641248@nixpkgs.nixlore.dev>
In-Reply-To: <499988.patch.0b8f171fe416@nixpkgs.nixlore.dev>
References: <499988@nixpkgs.nixlore.dev> <499988.patch.0b8f171fe416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499988#discussion_r2991641248
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/framework-control.nix b/nixos/modules/services/hardware/framework-control.nix
> @@ -0,0 +1,40 @@
> [...]
> +      serviceConfig = {
> +        Type = "simple";
> +        ExecStart = lib.getExe cfg.package;
> +        Restart = "on-failure";
> +        RestartSec = "5s";
> +        NoNewPrivileges = true;
> +        PrivateTmp = true;
> +      };

I'd apply some more hardening:
```nix
serviceConfig = {
  Type = "simple";
  ExecStart = lib.getExe cfg.package;
  Restart = "on-failure";
  RestartSec = "5s";

  DynamicUser = true;
  ProtectHome = true;
  PrivateDevices = true;
  ProtectHostname = "true";
  ProtectClock = true;
  ProtectKernelTunables = true;
  ProtectKernelModules = true;
  ProtectKernelLogs = true;
  ProtectControlGroups = "strict";
  ProtectProc = "invisible";

  LockPersonality = true;
  RestrictRealtime = true;
  RestrictNamespaces = true;

  SystemCallFilter = [ "@system-service" ];

  SystemCallErrorNumber = "EPERM";
  SystemCallArchitectures = "native";
  RestrictAddressFamilies = [
    "AF_INET"
    "AF_INET6"
  ];
};
````
maybe you need to tweak some parameters.
