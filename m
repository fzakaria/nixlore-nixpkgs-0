From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cliproxyapi: init at 7.2.146
Date: Sun, 02 Aug 2026 22:06:33 +0000
Message-ID: <532540.rc3700419028@nixpkgs.nixlore.dev>
In-Reply-To: <532540.rc3598881407@nixpkgs.nixlore.dev>
References: <532540@nixpkgs.nixlore.dev> <532540.rc3598881407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532540#discussion_r3700419028
X-GitHub-Login: ap-1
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

The upstream unit is minimal because it's a `--user` service dropped in by an install script, this hardening section is standard for nixpkgs service modules as far as I'm aware

Also, the VM test verifies that these arguments don't break the service
