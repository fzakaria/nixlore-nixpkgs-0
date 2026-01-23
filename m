From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drasl: init at 3.4.2
Date: Fri, 23 Jan 2026 16:29:42 +0000
Message-ID: <480696.rc2721946814@nixpkgs.nixlore.dev>
In-Reply-To: <480696.patch.465d889bc1f8@nixpkgs.nixlore.dev>
References: <480696@nixpkgs.nixlore.dev> <480696.patch.465d889bc1f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480696#discussion_r2721946814
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/drasl.nix b/nixos/modules/services/web-apps/drasl.nix
> @@ -0,0 +1,173 @@
> [...]
> +                        lib.recursiveUpdate (filterAttrs x) {
> +                          ClientSecretFile = "$CREDENTIALS_DIRECTORY/${getIndex x}";
> +                        }
> +                      else
> +                        filterAttrs x
> +                    ) cfg.settings.RegistrationOIDC;
> +                  }
> +              );

I would recommend to move this to the top most let in to increase readability.
