From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jellystat: init module
Date: Thu, 05 Nov 2026 14:01:05 +0000
Message-ID: <552946.rc4481354924@nixpkgs.nixlore.dev>
In-Reply-To: <552946.patch.03d7c60b5a14@nixpkgs.nixlore.dev>
References: <552946@nixpkgs.nixlore.dev> <552946.patch.03d7c60b5a14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552946#discussion_r4481354924
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellystat.nix b/nixos/modules/services/misc/jellystat.nix
> @@ -0,0 +1,335 @@
> [...]
> +      home = cfg.dataDir;
> +      createHome = true;
> +      description = "Jellystat service user";
> +    };
> +
> +    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.settings.port ];
> +
> +    systemd.tmpfiles.settings."10-jellystat" = {

I think we should allocate this with systemd's `StateDirectory=jellystat/backups jellystat/env` and let systemd allocate these directories. If a user wants an external directory they can be responsible for allocating the dirs.
