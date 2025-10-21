From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/plymouth: refresh
Date: Tue, 21 Oct 2025 23:59:52 +0000
Message-ID: <454358.rc2450002531@nixpkgs.nixlore.dev>
In-Reply-To: <454358.patch.6e1fb5d6b26c@nixpkgs.nixlore.dev>
References: <454358@nixpkgs.nixlore.dev> <454358.patch.6e1fb5d6b26c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454358#discussion_r2450002531
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
> @@ -99,6 +111,8 @@ in
>  
>        enable = mkEnableOption "Plymouth boot splash screen";
>  
> +      package = mkPackageOption pkgs "plymouth" { };

Maybe it would be better to move the entire default down here so people aren't locked out of modifying systemd?


```suggestion
      package = mkOption {
        description = "The plymouth package to use.";
        type = types.package;
        default = pkgs.plymouth.override {
          systemd = config.boot.initrd.systemd.package;
        };
        defaultText = literalExpression ''
          pkgs.plymouth.override {
            systemd = config.boot.initrd.systemd.package;
          }
        '';
      };
```
