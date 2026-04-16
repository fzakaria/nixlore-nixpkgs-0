From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/komodo-periphery: v2.0.0+ support
Date: Thu, 16 Apr 2026 23:21:22 +0000
Message-ID: <482922.rc3096935492@nixpkgs.nixlore.dev>
In-Reply-To: <482922.patch.ba380a05c9bb@nixpkgs.nixlore.dev>
References: <482922@nixpkgs.nixlore.dev> <482922.patch.ba380a05c9bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482922#discussion_r3096935492
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/komodo-periphery.nix b/nixos/modules/services/admin/komodo-periphery.nix
> @@ -292,37 +745,67 @@ in
> [...]
> +        SupplementaryGroups = lib.optional (cfg.dockerHost == null) "docker";
>          Restart = "on-failure";
>          RestartSec = "10s";
>          WorkingDirectory = cfg.rootDirectory;
>  
> +        # Generate environment file before starting (only if needed for direct config)
> +        # This runs as the service user (cfg.user) to ensure proper file permissions
> +        ExecStartPre = lib.mkIf needsEnvScript genEnvScript;

Use systemd.services.<name>.preStart instead
