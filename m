From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cliproxyapi: init at 7.2.146
Date: Thu, 16 Jul 2026 20:59:19 +0000
Message-ID: <532540.rc3598881407@nixpkgs.nixlore.dev>
In-Reply-To: <532540.patch.23600640ccea@nixpkgs.nixlore.dev>
References: <532540@nixpkgs.nixlore.dev> <532540.patch.23600640ccea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532540#discussion_r3598881407
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/cliproxyapi.nix b/nixos/modules/services/misc/cliproxyapi.nix
> @@ -0,0 +1,150 @@
> [...]
> +        RestartSec = 5;
> +        LoadCredential = secretsReplacement.credentials;
> +        EnvironmentFile = lib.mkIf (cfg.environmentFile != null) [ cfg.environmentFile ];
> +
> +        # Hardening
> +        CapabilityBoundingSet = "";
> +        NoNewPrivileges = true;
> +        ProtectSystem = "strict";

Why so many additional arguments? The official systemd unit doesn't have those

https://github.com/router-for-me/cliproxyapi-installer/blob/69e14232cc73ebc24d1f624aa7d2cbdee76315d3/cliproxyapi-installer#L631-L646
