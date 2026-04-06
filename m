From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/collectd: allow accessing the final package with applied plugins and minimalPackage
Date: Mon, 06 Apr 2026 00:14:40 +0000
Message-ID: <506074.rc3037532809@nixpkgs.nixlore.dev>
In-Reply-To: <506074.rc3036869028@nixpkgs.nixlore.dev>
References: <506074@nixpkgs.nixlore.dev> <506074.rc3036869028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506074#discussion_r3037532809
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/collectd.nix b/nixos/modules/services/monitoring/collectd.nix
> @@ -46,6 +46,20 @@ in
> [...]
>      package = lib.mkPackageOption pkgs "collectd" { };
>  
> +    finalPackage = lib.mkOption {
> +      readOnly = true;
> +      default = minimalPackage;
> +      defaultText = lib.literalExpression ''
> +        if config.services.collectd.buildMinimalPackage then
> +          cfg.package.override {

cfg is not used in defaultTexts because in the search that local variable does not exist and makes things harder than necessary to understand.
