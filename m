From: "blokyk" <blokyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lix: init buildMachines
Date: Wed, 01 Jul 2026 14:32:17 +0000
Message-ID: <537162.rc3506762117@nixpkgs.nixlore.dev>
In-Reply-To: <537162.patch.2619c3a59a40@nixpkgs.nixlore.dev>
References: <537162@nixpkgs.nixlore.dev> <537162.patch.2619c3a59a40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537162#discussion_r3506762117
X-GitHub-Login: blokyk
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

any reason for not hard-coding this?

i understand it theoretically brings more flexibilty, but i'm guessing we can't generate older/newer versions, so if the user wants to generate other versions they'd probably have to basically "reinvent the wheel" and just generate the .toml themselves.

(tbf this versioning is sure to create friction/maintenance burden anyway given that there's multiple supported lix version in nixpkgs, so if there's a format change between the two, we'd have to modify this module to support both versions, and then remove the old options in a later release once the old lix has been dropped from nixpkgs. honestly i think just guessing this value based on `nix.package.version` might be best.)
