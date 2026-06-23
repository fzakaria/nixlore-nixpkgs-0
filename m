From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] NixOS/plasma6: Modularize various services, avoid "with" & mixed use of "lib." / "inherits"
Date: Tue, 23 Jun 2026 09:25:41 +0000
Message-ID: <534124.rc3458548255@nixpkgs.nixlore.dev>
In-Reply-To: <534124.patch.a2f1b677a9a1@nixpkgs.nixlore.dev>
References: <534124@nixpkgs.nixlore.dev> <534124.patch.a2f1b677a9a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534124#discussion_r3458548255
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
> @@ -103,11 +103,26 @@ in
> [...]
> +      excludePackages = mkOption {
> +        description = "List of default packages to exclude from the configuration";
> +        type = types.listOf types.package;
> +        default = [ ];
> +        example = literalExpression "[ pkgs.kdePackages.elisa ]";
> +      };
> +      # FIXME: warn the user effectively about the potential danger of this option
> +      excludeRequiredPackages = mkOption {

I don't think we want to add an option which you are not supposed to use at all.
