From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus: remove absolute path literals
Date: Fri, 01 May 2026 02:43:31 +0000
Message-ID: <511569.rc3171830472@nixpkgs.nixlore.dev>
In-Reply-To: <511569.patch.cf3e31dcf0e0@nixpkgs.nixlore.dev>
References: <511569@nixpkgs.nixlore.dev> <511569.patch.cf3e31dcf0e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511569#discussion_r3171830472
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/snmp.nix b/nixos/modules/services/monitoring/prometheus/exporters/snmp.nix
> @@ -24,13 +24,10 @@ let
> [...]
> -          If you would like to avoid that, please set enableConfigCheck to false.
> -        '' /.
> -        + file
> -      );
> +      (lib.warn ''
> +        ${logPrefix}: configuration file "${file}" is being copied to the nix-store.
> +        If you would like to avoid that, please set enableConfigCheck to false.
> +      '' (builtins.toFile (builtins.baseNameOf file) (builtins.readFile file)));

This change is... wild. It reads the entire file into the nix evaluator just to throw it away!

Pattern changes like this across the whole repo should be added to `lib`. Then we can see the impact of changing the implementation of that function in `lib`, especially for a full config.
