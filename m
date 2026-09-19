From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/terraform-backend: init module
Date: Sat, 19 Sep 2026 16:44:44 +0000
Message-ID: <554986.rc4053855775@nixpkgs.nixlore.dev>
In-Reply-To: <554986.patch.060f62784ffd@nixpkgs.nixlore.dev>
References: <554986@nixpkgs.nixlore.dev> <554986.patch.060f62784ffd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554986#discussion_r4053855775
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/terraform-backend.nix b/nixos/modules/services/development/terraform-backend.nix
> @@ -0,0 +1,211 @@
> [...]
> +        '';
> +      }
> +    ];
> +
> +    warnings = lib.optional (cfg.settings ? KMS_KEY) ''
> +      services.terraform-backend.settings.KMS_KEY puts the state encryption key in the
> +      world-readable Nix store. Use services.terraform-backend.kmsKeyFile instead.
> +    '';

The HTTP basic auth is also basically unsafe because it doesn't seem to provide for any sort of password rotation at all. We should discourage that. Upstream does a bit of that:

> so it should only be used in secure or testing environments.

But I don't think this is strong enough. Only "testing" is valid, but even then, I'd rather have an integration test that's realistic.
Assuming "secure" is a bad idea for the state, because it's usually a high value target, mapping out the infra at least, and often providing credentials.
