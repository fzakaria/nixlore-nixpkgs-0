From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus: remove absolute path literals
Date: Fri, 01 May 2026 07:43:24 +0000
Message-ID: <511569.rc3172499768@nixpkgs.nixlore.dev>
In-Reply-To: <511569.rc3171830472@nixpkgs.nixlore.dev>
References: <511569@nixpkgs.nixlore.dev> <511569.rc3171830472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511569#discussion_r3172499768
X-GitHub-Login: ameertaweel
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

What do you think about the idea mentioned here?
https://discourse.nixos.org/t/remove-all-absolute-path-literals-from-nixpkgs/77245/13
