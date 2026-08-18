From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aurral: init at 2.8.0
Date: Tue, 18 Aug 2026 09:53:42 +0000
Message-ID: <552984.rc3802971676@nixpkgs.nixlore.dev>
In-Reply-To: <552984.rc3802882081@nixpkgs.nixlore.dev>
References: <552984@nixpkgs.nixlore.dev> <552984.rc3802882081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552984#discussion_r3802971676
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/aurral.nix b/nixos/modules/services/misc/aurral.nix
> @@ -0,0 +1,170 @@
> [...]
> +        RootDirectory = "/run/aurral";
> +        WorkingDirectory = "/var/lib/aurral";
> +        ReadWritePaths = "";
> +        ProtectSystem = "strict";
> +        BindPaths = [
> +          "/var/lib/aurral"
> +        ]
> +        ++ cfg.directories;

Ah, this should probably have a `systemd-tmpfiles` rule to accompany it, or alternatively be prefixed with a `-`. Or else, the service will fail to start if the directory does not already exist
