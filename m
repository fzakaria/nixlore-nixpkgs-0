From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iocaine: 2.5.1 -> 3.5.1; nixos/iocaine: init module
Date: Fri, 03 Jul 2026 00:30:36 +0000
Message-ID: <527821.rc3516770742@nixpkgs.nixlore.dev>
In-Reply-To: <527821.rc3435364360@nixpkgs.nixlore.dev>
References: <527821@nixpkgs.nixlore.dev> <527821.rc3435364360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527821#discussion_r3516770742
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iocaine.nix b/nixos/modules/services/networking/iocaine.nix
> @@ -0,0 +1,254 @@
> [...]
> +        serviceConfig.SupplementaryGroups = [ "iocaine" ];
> +      };
> +
> +      caddy = mkIf hasUDSbind {
> +        requires = [ "iocaine.service" ];
> +        after = [ "iocaine.service" ];
> +        serviceConfig.SupplementaryGroups = [ "iocaine" ];
> +      };

I'm not sure how you'd achieve that soft dependency, would it just be removing this whole snippet? or is there additional configuration required for that
