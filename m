From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/man-db: add option to generate cache at runtime
Date: Tue, 10 Feb 2026 06:52:42 +0000
Message-ID: <488395.rc2786125895@nixpkgs.nixlore.dev>
In-Reply-To: <488395.patch.5d7f64409495@nixpkgs.nixlore.dev>
References: <488395@nixpkgs.nixlore.dev> <488395.patch.5d7f64409495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488395#discussion_r2786125895
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/man-db.nix b/nixos/modules/misc/man-db.nix
> @@ -65,41 +67,79 @@ in
> [...]
> +          serviceConfig = {
> +            CacheDirectory = "man";
> +            RuntimeDirectory = "mandb";
> +            User = "mandb";
> +            BindReadOnlyPaths = [ "/dev/null:/etc/man_db.conf" ]; # mandb will still read /etc/man_db.conf if it exists, even when setting -C path/to/config.conf
> +            ProtectSystem = "strict";
> +          };
> +          wantedBy = [ "default.target" ];

This updates the database everytime you boot? Given how slow this is, this service shouldn't be part of the boot process, maybe use a timer to start it periodically.
