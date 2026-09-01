From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bookorbit: init at 2.8.1, nixos/bookorbit: init module
Date: Tue, 01 Sep 2026 12:51:02 +0000
Message-ID: <531375.rc3904253495@nixpkgs.nixlore.dev>
In-Reply-To: <531375.patch.26f949b70863@nixpkgs.nixlore.dev>
References: <531375@nixpkgs.nixlore.dev> <531375.patch.26f949b70863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531375#discussion_r3904253495
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bookorbit.nix b/nixos/modules/services/web-apps/bookorbit.nix
> @@ -0,0 +1,237 @@
> [...]
> +          RestrictNamespaces = true;
> +          ProtectProc = "invisible";
> +          ProcSubset = "pid";
> +          DeviceAllow = [ "" ];
> +        };
> +      };
> +
> +      postgresql-setup.serviceConfig.ExecStartPost =

This should probably be behind `cfg.createDatabaseLocally` as well. Apart from that, LGTM
