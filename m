From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wanderer: init at 0.21.0, nixos/wanderer: init
Date: Wed, 22 Oct 2025 16:55:43 +0000
Message-ID: <445238.rc2452732611@nixpkgs.nixlore.dev>
In-Reply-To: <445238.rc2450170496@nixpkgs.nixlore.dev>
References: <445238@nixpkgs.nixlore.dev> <445238.rc2450170496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445238#discussion_r2452732611
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wanderer.nix b/nixos/modules/services/web-apps/wanderer.nix
> @@ -0,0 +1,300 @@
> [...]
> +        group = cfg.group;
> +        isSystemUser = true;
> +      };
> +    };
> +
> +    users.groups = lib.mkIf (cfg.group == "wanderer") {
> +      wanderer = { };
> +    };

Looks like `DynamicUser` works!
