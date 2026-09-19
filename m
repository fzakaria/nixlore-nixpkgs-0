From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/terraform-backend: init module
Date: Sat, 19 Sep 2026 16:30:39 +0000
Message-ID: <554986.rc4053817507@nixpkgs.nixlore.dev>
In-Reply-To: <554986.patch.060f62784ffd@nixpkgs.nixlore.dev>
References: <554986@nixpkgs.nixlore.dev> <554986.patch.060f62784ffd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554986#discussion_r4053817507
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/terraform-backend.nix b/nixos/modules/services/development/terraform-backend.nix
> @@ -0,0 +1,211 @@
> [...]
> +    warnings = lib.optional (cfg.settings ? KMS_KEY) ''
> +      services.terraform-backend.settings.KMS_KEY puts the state encryption key in the
> +      world-readable Nix store. Use services.terraform-backend.kmsKeyFile instead.
> +    '';
> +
> +    services.terraform-backend.settings.KMS_KEY_FILE = lib.mkIf (cfg.kmsKeyFile != null) (
> +      lib.mkDefault "%d/kms-key"
> +    );

This isn't quite explicit in the RFC 42 text, but I think we should avoid indirections like this. Part 2 of the RFC already encourages module authors to limit the number of modeled options inside `settings`, so we don't need to emphasize it because of hypothetical anticipated bloat.
Or did you run into a problem when declaring an option for `settings.KMS_KEY_FILE`?
