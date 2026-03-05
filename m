From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/forgejo.runner: initialize module
Date: Thu, 05 Mar 2026 20:21:50 +0000
Message-ID: <496325.rc2892087811@nixpkgs.nixlore.dev>
In-Reply-To: <496325.patch.f7767d001de0@nixpkgs.nixlore.dev>
References: <496325@nixpkgs.nixlore.dev> <496325.patch.f7767d001de0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496325#discussion_r2892087811
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/forgejo-runner.nix b/nixos/modules/services/continuous-integration/forgejo-runner.nix
> @@ -0,0 +1,289 @@
> [...]
> +      description = ''
> +        Forgejo Actions Runner instances.
> +      '';
> +      type = attrsOf (submodule {
> +        options = {
> +          enable = mkEnableOption "Forgejo Actions Runner instance";
> +
> +          name = mkOption {

Maybe this should default to its own key in this instances hash?

It feels like `services.forgejo.runner.instances."test" = {}` should be enough to define `name` as `test`
