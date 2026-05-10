From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] leantime: init with module at 3.6.2
Date: Sun, 10 May 2026 21:59:38 +0000
Message-ID: <487681.rc3215590395@nixpkgs.nixlore.dev>
In-Reply-To: <487681.patch.31e4c04a97e5@nixpkgs.nixlore.dev>
References: <487681@nixpkgs.nixlore.dev> <487681.patch.31e4c04a97e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487681#discussion_r3215590395
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/leantime.nix b/nixos/modules/services/web-apps/leantime.nix
> @@ -0,0 +1,336 @@
> [...]
> +      '';
> +    };
> +
> +    systemd.services."phpfpm-${cfg.pool.name}".serviceConfig.EnvironmentFile = mkIf (
> +      cfg.pool.name == name && cfg.environmentFile != null
> +    ) cfg.environmentFile;
> +
> +    systemd.tmpfiles.rules = mkIf (cfg.dataDir == "/var/lib/leantime") [

Is there a reason the dataDir is coded like this? We use a custom dataDir and this wouldn't allow the creation of new folders
