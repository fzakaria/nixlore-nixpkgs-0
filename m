From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wordpress: add finalPackage attribute
Date: Tue, 14 Apr 2026 21:36:36 +0000
Message-ID: <480739.rc3082648357@nixpkgs.nixlore.dev>
In-Reply-To: <480739.rc3079393702@nixpkgs.nixlore.dev>
References: <480739@nixpkgs.nixlore.dev> <480739.rc3079393702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480739#discussion_r3082648357
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
> @@ -157,6 +157,15 @@ let
>      {
>        options = {
>          package = mkPackageOption pkgs "wordpress" { };
> +        finalPackage = mkOption {
> +          type = types.package;
> +          readOnly = true;
> +          default = pkg name config;

That's just due to `types.submodule` for `services.wordpress.sites`, no? Submodules get the attr name as `name` and that looks like the only source of `hostName` to me.
