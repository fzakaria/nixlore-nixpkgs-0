From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cockpit: add plugin system; cockpit-zfs: init at 1.2.12-2
Date: Sun, 30 Nov 2025 20:37:19 +0000
Message-ID: <465963.rc2574794068@nixpkgs.nixlore.dev>
In-Reply-To: <465963.patch.f8ba1757c62d@nixpkgs.nixlore.dev>
References: <465963@nixpkgs.nixlore.dev> <465963.patch.f8ba1757c62d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465963#discussion_r2574794068
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/cockpit.nix b/nixos/modules/services/monitoring/cockpit.nix
> @@ -109,16 +121,20 @@ in
> [...]
> -      ];
> -      "cockpit-wsinstance-https@".path = [
> -        config.programs.ssh.package
> -        cfg.package
> -      ];
> -    };
> +    systemd.services =
> +      (mkIf (cfg.settings ? LoginTo -> cfg.settings.LoginTo) {

mkMerge
