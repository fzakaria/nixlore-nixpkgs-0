From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/geoclue2: RFC 42 compliance
Date: Mon, 03 Aug 2026 18:34:52 +0000
Message-ID: <548689.rc3706750843@nixpkgs.nixlore.dev>
In-Reply-To: <548689.patch.5d430012ea91@nixpkgs.nixlore.dev>
References: <548689@nixpkgs.nixlore.dev> <548689.patch.5d430012ea91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548689#discussion_r3706750843
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
> @@ -7,242 +7,324 @@
> [...]
> +            allowed = true;
> +            system = false;
> +          };
> +          "lipstick" = {
> +            allowed = true;
> +            system = false;
> +          };
> +        };

Since the default for `appConfig` is set for the `attrsOf` as a whole, if anything sets something in `appConfig`, it will remove all the default values. Previously this was handled by unconditionally setting the default in the config (rather than having a default value), but I'm not fond of this solution. Maybe there should be a `defaultAppConfig` option that sets it? Or maybe things should just be kept the way they are.
