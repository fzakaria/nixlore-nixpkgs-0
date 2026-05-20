From: "laurentS" <laurentS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rauthy: init module
Date: Wed, 20 May 2026 20:25:10 +0000
Message-ID: <513768.rc3276951810@nixpkgs.nixlore.dev>
In-Reply-To: <513768.patch.f3640c64d73e@nixpkgs.nixlore.dev>
References: <513768@nixpkgs.nixlore.dev> <513768.patch.f3640c64d73e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513768#discussion_r3276951810
X-GitHub-Login: laurentS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/rauthy.nix b/nixos/modules/services/security/rauthy.nix
> @@ -0,0 +1,182 @@
> [...]
> +  settings = format.generate "rauthy-config.toml" cfg.settings;
> +in
> +{
> +  options.services.rauthy = {
> +    enable = lib.mkEnableOption "Rauthy";
> +    package = lib.mkPackageOption pkgs "rauthy" { };
> +    settings = lib.mkOption {
> +      type = format.type;

```suggestion
    settings = lib.mkOption {
      type = lib.types.submodule {
      freeformType = format.type;
```
Using a freeform submodule would allow using nix syntax here and also validate specific options that are required, maybe the ones in [minimal production config](https://sebadob.github.io/rauthy/config/config_minimal.html).
