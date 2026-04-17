From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linkding: init at v1.45.0
Date: Fri, 17 Apr 2026 16:46:40 +0000
Message-ID: <509346.rc3101874760@nixpkgs.nixlore.dev>
In-Reply-To: <509346.patch.5c55071c5b8e@nixpkgs.nixlore.dev>
References: <509346@nixpkgs.nixlore.dev> <509346.patch.5c55071c5b8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509346#discussion_r3101874760
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/linkding.nix b/nixos/modules/services/web-apps/linkding.nix
> @@ -0,0 +1,407 @@
> [...]
> +        ];
> +        StateDirectoryMode = "0750";
> +        NoNewPrivileges = true;
> +        PrivateTmp = true;
> +        PrivateDevices = true;
> +        ProtectSystem = "strict";
> +        ProtectHome = true;
> +        ReadWritePaths = [ cfg.dataDir ];

A few more hardening options, just to add a little bit more security(also you may want to consider moving the other hardening options here, just for clarity, not necessary though):
```suggestion
        ReadWritePaths = [ cfg.dataDir ];
        # Hardening
        PrivateMounts = true;
        ProtectClock = true;
        ProtectControlGroups = true;
        ProtectHostname = true;
        ProtectKernelLogs = true;
        ProtectKernelModules = true;
        ProtectKernelTunables = true;
        ProtectProc = "invisible";
        RemoveIPC = true;
        RestrictRealtime = true;
        RestrictSUIDSGID = true;
```
