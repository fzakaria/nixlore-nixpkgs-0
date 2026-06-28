From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portmaster: init at 2.2.1; nixos/portmaster: init
Date: Sun, 28 Jun 2026 20:37:21 +0000
Message-ID: <442904.rc3488499141@nixpkgs.nixlore.dev>
In-Reply-To: <442904.rc3408437928@nixpkgs.nixlore.dev>
References: <442904@nixpkgs.nixlore.dev> <442904.rc3408437928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442904#discussion_r3488499141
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

In addition to this target package updates create new profiles for application leaving old ones and losing traffic history. I think if this behaviour is unavoidable we shouldn't create full store path identity fingerprints by default and instead use path/cmdline regexps like I have above.
