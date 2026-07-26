From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netplan: 0.106.1 -> 1.2.2
Date: Sun, 26 Jul 2026 22:45:42 +0000
Message-ID: <521006.rc3653609920@nixpkgs.nixlore.dev>
In-Reply-To: <521006.patch.ab20775a1732@nixpkgs.nixlore.dev>
References: <521006@nixpkgs.nixlore.dev> <521006.patch.ab20775a1732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521006#discussion_r3653609920
X-GitHub-Login: nikstur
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

Let's only have a simple enable option. This is consistent with what other services do and is fine-grained enough. The separate install option is not needed IMO.

```suggestion
  config = mkIf cfg.enable {
```
