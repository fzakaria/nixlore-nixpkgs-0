From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] omniroute: init at 3.8.53, add nixos module
Date: Tue, 27 Oct 2026 20:31:04 +0000
Message-ID: <548454.rc4393798890@nixpkgs.nixlore.dev>
In-Reply-To: <548454.rc4392979377@nixpkgs.nixlore.dev>
References: <548454@nixpkgs.nixlore.dev> <548454.rc4392979377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548454#discussion_r4393798890
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/omniroute.nix b/nixos/modules/services/web-apps/omniroute.nix
> @@ -0,0 +1,129 @@
> [...]
> +            DATA_DIR = lib.mkOption {
> +              type = lib.types.str;
> +              default = "/var/lib/omniroute";
> +              description = ''
> +                Directory for the database, backups and other files.
> +                Has to be made accessible via systemd, because the service runs as DynamicUser.
> +              '';
> +            };

I was going for it, as it is a different default value from upstream and it was at first in multiple places. But it doesn't really make sense from a practical standpoint. I remove it.
