From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] homebox: 0.25.0 -> 0.26.2
Date: Fri, 26 Jun 2026 14:18:51 +0000
Message-ID: <532071.rc3481970720@nixpkgs.nixlore.dev>
In-Reply-To: <532071.patch.cdb300c9a34d@nixpkgs.nixlore.dev>
References: <532071@nixpkgs.nixlore.dev> <532071.patch.cdb300c9a34d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532071#discussion_r3481970720
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/homebox.nix b/nixos/modules/services/web-apps/homebox.nix
> @@ -121,18 +150,61 @@ in
>          }
>        ];
>      };
> +    systemd.services.homebox-setup =
> +      mkIf (cfg.settings.HBOX_AUTH_API_KEY_PEPPER_FILE == "/etc/homebox/api-pepper-secret")

This always accesses HBOX_AUTH_API_KEY_PEPPER. People might still want to set it using the non _FILE version, in which case this errors.
