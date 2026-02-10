From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/man-db: add option to generate cache at runtime
Date: Tue, 10 Feb 2026 14:35:47 +0000
Message-ID: <488395.rc2788337200@nixpkgs.nixlore.dev>
In-Reply-To: <488395.rc2786125895@nixpkgs.nixlore.dev>
References: <488395@nixpkgs.nixlore.dev> <488395.rc2786125895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488395#discussion_r2788337200
X-GitHub-Login: gravndal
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

This doesn't block boot (or system activation), it's intentionally not of `Type=oneshot` for that specific reason.

But just to sanity check I did reboot just now after deleting the cache, and yes, it doesn't block boot, even while it's still running as I'm typing this.

It also only has to happen once per system activation, so I don't see much reason for running it periodically.
