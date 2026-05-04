From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] motus: init at 0.4.0
Date: Mon, 04 May 2026 13:23:51 +0000
Message-ID: <516408.rc3181839688@nixpkgs.nixlore.dev>
In-Reply-To: <516408@nixpkgs.nixlore.dev>
References: <516408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516408#discussion_r3181839688
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/motus.nix b/nixos/modules/programs/motus.nix
> @@ -0,0 +1,35 @@
> [...]
> +    enable = lib.mkEnableOption "motus, a dead simple password generator";
> +
> +    package = lib.mkPackageOption pkgs "motus" { };
> +
> +    enableClipboard = lib.mkOption {
> +      type = lib.types.bool;
> +      default = config.services.xserver.enable || config.services.displayManager.enable;
> +      defaultText = lib.literalExpression "config.services.xserver.enable || config.services.displayManager.enable";

```suggestion
      default = config.services.graphical-desktop.enable;
      defaultText = lib.literalExpression "config.services.graphical-desktop.enable";
```
