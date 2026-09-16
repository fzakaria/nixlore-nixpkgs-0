From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ONLYOFFICE DesktopEditors: updates
Date: Wed, 16 Sep 2026 21:46:50 +0000
Message-ID: <526315.rc4031079819@nixpkgs.nixlore.dev>
In-Reply-To: <526315.patch.156a0b2e84fa@nixpkgs.nixlore.dev>
References: <526315@nixpkgs.nixlore.dev> <526315.patch.156a0b2e84fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526315#discussion_r4031079819
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/onlyoffice.nix b/nixos/modules/programs/onlyoffice.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +    package = lib.mkPackageOption pkgs "onlyoffice-desktopeditors" { };
> +
> +    extraFontPackages = lib.mkOption {
> +      type = lib.types.listOf lib.types.package;
> +      default = [ ];
> +      example = lib.literalExpression "[ pkgs.nanum pkgs.liberation_ttf ]";
> +      description = "Additional fonts to include with onlyoffice. Defaults to fonts.packages.";

The default can be expressed with the module system:


```suggestion
      default = config.fonts.packages;
      defaultText = lib.literalExpression "config.fonts.packages";
      example = lib.literalExpression "[ pkgs.nanum pkgs.liberation_ttf ]";
      description = "Additional fonts to include with onlyoffice.";
```
