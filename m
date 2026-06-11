From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/syncthing: fix defaults config and use PATCH for settings
Date: Thu, 11 Jun 2026 09:23:37 +0000
Message-ID: <529449.rc3394740519@nixpkgs.nixlore.dev>
In-Reply-To: <529449.patch.c13c604a7a04@nixpkgs.nixlore.dev>
References: <529449@nixpkgs.nixlore.dev> <529449.patch.c13c604a7a04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529449#discussion_r3394740519
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -309,14 +309,39 @@ let
> [...]
> +      (lib.optionalString (cleanedConfig ? defaults) (
> +        lib.pipe cleanedConfig.defaults [
> +          builtins.attrNames
> +          (map (
> +            subOption:
> +            let
> +              # /rest/config/defaults/ignores only supports PUT
> +              method = if subOption == "ignores" then "PUT" else "PATCH";

And again, what is wrong with `PUT` for the other options?
