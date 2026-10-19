From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atlantis: init
Date: Mon, 19 Oct 2026 22:32:34 +0000
Message-ID: <438725.rc4319544191@nixpkgs.nixlore.dev>
In-Reply-To: <438725.patch.7fb299e9ba6d@nixpkgs.nixlore.dev>
References: <438725@nixpkgs.nixlore.dev> <438725.patch.7fb299e9ba6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438725#discussion_r4319544191
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/atlantis.nix b/nixos/modules/services/web-apps/atlantis.nix
> @@ -0,0 +1,205 @@
> [...]
> +    assertions = [
> +      {
> +        assertion = builtins.intersectAttrs cfg.credentials cfg.environment == { };
> +        message = "services.atlantis.credentials and services.atlantis.environment must not define the same environment variable names.";
> +      }
> +    ];
> +
> +    environment.systemPackages = [ cfg.package ];

Is this necessary?
