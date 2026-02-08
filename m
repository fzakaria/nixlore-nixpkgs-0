From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/authelia: add minimal working example for settings
Date: Sun, 08 Feb 2026 11:18:38 +0000
Message-ID: <488274.rc2779152284@nixpkgs.nixlore.dev>
In-Reply-To: <488274.patch.95380db4b7f7@nixpkgs.nixlore.dev>
References: <488274@nixpkgs.nixlore.dev> <488274.patch.95380db4b7f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488274#discussion_r2779152284
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/authelia.nix b/nixos/modules/services/security/authelia.nix
> @@ -297,24 +297,25 @@ in
> [...]
> +                    domain = "example.com";
> +                    authelia_url = "https://auth.example.com";
> +                  }
> +                ];
> +              };
> +
> +              authentication_backend.file.path = "/var/lib/authelia/users_database.yml";
> +              access_control.default_policy = "deny";

Since the `access_control.default_policy` is optional and `deny` is already the default and recommended value, I don't think it is useful to explicit it in the example.

But instead, defining one or two rules in the example would provide more useful documentation for users.

- https://www.authelia.com/configuration/security/access-control/#default_policy
