From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neolight: init at 1.4.0
Date: Fri, 22 Aug 2025 18:24:39 +0000
Message-ID: <434361.rc2294393614@nixpkgs.nixlore.dev>
In-Reply-To: <434361.patch.f414de75796d@nixpkgs.nixlore.dev>
References: <434361@nixpkgs.nixlore.dev> <434361.patch.f414de75796d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434361#discussion_r2294393614
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/neolight.nix b/nixos/modules/services/x11/neolight.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +let
> +  cfg = config.services.xserver.xkb.neolight;
> +in
> +{
> +  options.services.xserver.xkb.neolight = {
> +    package = lib.mkPackageOption pkgs "neolight" { };
> +    enable = lib.mkEnableOption "neolight xkb layout, extra keyboard layers for programming based on Neo";

We really need to provide more information on what this actually does and how to use the layout, either here or in the NixOS manual.

Also, you should add a test case to `nixosTests.keymap` (see nixos/tests/keymap.nix). There is one already for neo and one for extraLayout that you can adapt.
