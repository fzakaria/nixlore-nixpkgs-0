From: "mvitale1989" <mvitale1989@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netplan: 0.106.1 -> 1.2.2
Date: Mon, 27 Jul 2026 19:13:37 +0000
Message-ID: <521006.rc3660191802@nixpkgs.nixlore.dev>
In-Reply-To: <521006.rc3653609920@nixpkgs.nixlore.dev>
References: <521006@nixpkgs.nixlore.dev> <521006.rc3653609920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521006#discussion_r3660191802
X-GitHub-Login: mvitale1989
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netplan.nix b/nixos/modules/services/networking/netplan.nix
> @@ -0,0 +1,69 @@
> [...]
> +          }
> +        '';
> +        description = "Netplan YAML configuration files to write under /etc/netplan/";
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.install {

If a user only wants to install the CLI tool, `enviroment.systemPackages = [ pkgs.netplan ]` is not sufficient, due to `netplan` relying on systemd generators during normal invocations. So `systemd.packages = [ pkgs.netplan ]` must be set to get a functioning netplan CLI.

Still it should be fine to be consistent and merge `install` into `enable`, since netplan is anyway a noop if the configuration is empty
