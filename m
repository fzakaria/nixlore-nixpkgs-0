From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lix: init buildMachines
Date: Wed, 01 Jul 2026 15:24:49 +0000
Message-ID: <537162.rc3507145356@nixpkgs.nixlore.dev>
In-Reply-To: <537162.rc3506762117@nixpkgs.nixlore.dev>
References: <537162@nixpkgs.nixlore.dev> <537162.rc3506762117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537162#discussion_r3507145356
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/lix-remote-build.nix b/nixos/modules/config/lix-remote-build.nix
> @@ -0,0 +1,211 @@
> [...]
> +    lix.buildMachines = lib.mkOption {
> +      default = { };
> +      description = ''
> +        Lix TOML configuration for remote builders
> +      '';
> +      type = types.submodule {
> +        options = {
> +          version = mkOption {

A compromise could be setting `internal = true`. That would still be part of the rfc42-style config, allowing external changes, but the option would be hidden from docs and not fall within nixpkgs stability guarantees.
