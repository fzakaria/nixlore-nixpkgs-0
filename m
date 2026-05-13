From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdm: use systemd-userdbd
Date: Wed, 13 May 2026 17:03:30 +0000
Message-ID: <519148.rc3236104092@nixpkgs.nixlore.dev>
In-Reply-To: <519148.patch.d0e9d50fb3e7@nixpkgs.nixlore.dev>
References: <519148@nixpkgs.nixlore.dev> <519148.patch.d0e9d50fb3e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519148#discussion_r3236104092
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/gdm.nix b/nixos/modules/services/display-managers/gdm.nix
> @@ -397,6 +349,13 @@ in
> [...]
>              }
> +            {
> +              name = "env";
> +              control = "required";
> +              modulePath = "${config.security.pam.package}/lib/security/pam_env.so";
> +              settings.conffile = "/etc/pam/environment";
> +              settings.readenv = 0;
> +            }

Why the move here? (Not doubting it, but some detail in the commit message would be great.)
