From: "blokyk" <blokyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lix: init buildMachines
Date: Wed, 01 Jul 2026 14:33:25 +0000
Message-ID: <537162.rc3506770195@nixpkgs.nixlore.dev>
In-Reply-To: <537162.rc3506762117@nixpkgs.nixlore.dev>
References: <537162@nixpkgs.nixlore.dev> <537162.rc3506762117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537162#discussion_r3506770195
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

(if you want to keep `.version`, i would at least set the default value based on `nix.package.version` and/or add a warning when `nix.package.version` doesn't support it)
