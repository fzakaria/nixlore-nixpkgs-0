From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Thu, 20 Aug 2026 11:09:55 +0000
Message-ID: <547171.rc3820972963@nixpkgs.nixlore.dev>
In-Reply-To: <547171.patch.673289b13088@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.patch.673289b13088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3820972963
X-GitHub-Login: Qubasa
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

generating vars with direct nix invocation `--file`, the config is evaluated through eval-config.nix with only that module, so networking.hostName falls back to the NixOS default `nixos`
 and generating vars over a flake `--flake` will get the real hostname, this leads to different secret directory paths, even though the code didn't change.    Combined with the GC problem above this is a data-loss path.
