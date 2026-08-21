From: "prescientmoon" <prescientmoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Fri, 21 Aug 2026 13:37:56 +0000
Message-ID: <547171.rc3830631527@nixpkgs.nixlore.dev>
In-Reply-To: <547171.rc3820972963@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.rc3820972963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3830631527
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/nix/jsonify.nix b/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/nix/jsonify.nix
> @@ -0,0 +1,155 @@
> [...]
> +
> +  # If the configuration has been evaluated already, simply keep it that way.
> +  # Otherwise, evaluate it.
> +  cfg =
> +    if configuration._type or null == "configuration" then
> +      configuration.config.secrets
> +    else
> +      (import (pkgsTarget'.path + "/nixos/lib/eval-config.nix") {

The file passed to `--file` is meant to be the configuration's entry point, which would then import all the other modules. I think this is the same as `nixos-rebuild`'s `--file`, so it shouldn't be an isuse.
