From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portmaster: init at 2.2.1; nixos/portmaster: init
Date: Sat, 13 Jun 2026 18:56:55 +0000
Message-ID: <442904.rc3408437928@nixpkgs.nixlore.dev>
In-Reply-To: <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
References: <442904@nixpkgs.nixlore.dev> <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442904#discussion_r3408437928
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/portmaster.nix b/nixos/modules/services/networking/portmaster.nix
> @@ -0,0 +1,759 @@
> [...]
> +      example = "/run/secrets/portmaster-secrets.json";
> +      description = ''
> +        Sensitive global settings JSON file merged last into runtime
> +        {file}`config.json`, keeping secret values out of the Nix store.
> +      '';
> +    };
> +
> +    managedProfiles = mkOption {

Any chance you can add support for automatically resolving paths for programs that are being reported as `.foobar-wrapped`? For instance:

https://github.com/user-attachments/assets/233f38e9-3572-4b70-9ad4-eff880e72e41

An example solution would be to automatically add both `.*/bin/foobar` and `.*/bin/.foobar-wrapped`, or even a single `.*/bin/.?foobar(-wrapped)?$` to allowed paths.
