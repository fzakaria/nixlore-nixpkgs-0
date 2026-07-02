From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/labgrid/exporter: init
Date: Thu, 02 Jul 2026 05:12:08 +0000
Message-ID: <528949.rc3510618158@nixpkgs.nixlore.dev>
In-Reply-To: <528949.rc3507281939@nixpkgs.nixlore.dev>
References: <528949@nixpkgs.nixlore.dev> <528949.rc3507281939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528949#discussion_r3510618158
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/labgrid/exporter.nix b/nixos/modules/services/development/labgrid/exporter.nix
> @@ -0,0 +1,198 @@
> [...]
> +      name = lib.mkOption {
> +        default = "";
> +        type = lib.types.str;
> +        description = "public name of this exporter (defaults to the system hostname)";
> +      };
> +
> +      hostname = lib.mkOption {
> +        default = "";

Both the defaults for name and hostname are internally defaulting to the hostname.

I thought it might be best not to duplicate that behaviour, but if desired, I can set the nix default value to the hostname as well and always pass it explicitly to the exporter?
