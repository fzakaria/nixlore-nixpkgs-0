From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hysteria: init
Date: Sun, 31 May 2026 12:40:32 +0000
Message-ID: <526319.rc3330219290@nixpkgs.nixlore.dev>
In-Reply-To: <526319.patch.ffbbc5de9611@nixpkgs.nixlore.dev>
References: <526319@nixpkgs.nixlore.dev> <526319.patch.ffbbc5de9611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526319#discussion_r3330219290
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hysteria.nix b/nixos/modules/services/networking/hysteria.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +let
> +  cfg = config.services.hysteria;
> +in
> +{
> +  meta.maintainers = with lib.maintainers; [ blaobla ];
> +
> +  options.services.hysteria = with lib; {

`with lib;` is discouraged, see https://github.com/NixOS/nixpkgs/issues/208242
```suggestion
  options.services.hysteria = {
```
Consider adding
```nix
  inherit (lib) mkEnableOption mkPackageOption mkOption mkIf ...;
```
to local variables, right beside cfg
