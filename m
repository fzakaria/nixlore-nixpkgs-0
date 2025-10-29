From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kloak: init at 0.5.6-1 + module init
Date: Wed, 29 Oct 2025 16:14:08 +0000
Message-ID: <456709.rc2474113067@nixpkgs.nixlore.dev>
In-Reply-To: <456709.patch.8c645ae3b42b@nixpkgs.nixlore.dev>
References: <456709@nixpkgs.nixlore.dev> <456709.patch.8c645ae3b42b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456709#discussion_r2474113067
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/kloak.nix b/nixos/modules/services/security/kloak.nix
> @@ -0,0 +1,79 @@
> [...]
> +    enable = lib.mkEnableOption "kloak, a keystroke-level online anonymization kernel";
> +
> +    package = lib.mkOption {
> +      type = lib.types.package;
> +      default = pkgs.kloak;
> +      defaultText = lib.literalExpression "pkgs.kloak";
> +      description = "The kloak package to use.";
> +    };

There's an abstraction that does exactly that:
```suggestion
    package = lib.mkPackageOption pkgs "kloak" { };
```
