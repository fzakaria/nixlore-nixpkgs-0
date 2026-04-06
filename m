From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/kopia: init module
Date: Mon, 06 Apr 2026 17:00:33 +0000
Message-ID: <494870.rc3040589853@nixpkgs.nixlore.dev>
In-Reply-To: <494870.patch.1dbdc9514710@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev> <494870.patch.1dbdc9514710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870#discussion_r3040589853
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/kopia/repository-service.nix b/nixos/modules/services/backup/kopia/repository-service.nix
> @@ -0,0 +1,649 @@
> [...]
> +        ) cfg.backups
> +      );
> +
> +      systemd.services = lib.mapAttrs' (
> +        name: backup:
> +        let
> +          kopiaExe = lib.getExe cfg.package;
> +          repo = backup.repository;

Please inline
