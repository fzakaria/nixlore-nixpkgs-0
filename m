From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libreqos: init at 2.2
Date: Thu, 13 Aug 2026 14:01:09 +0000
Message-ID: <549846.rc3776018105@nixpkgs.nixlore.dev>
In-Reply-To: <549846.rc3759883976@nixpkgs.nixlore.dev>
References: <549846@nixpkgs.nixlore.dev> <549846.rc3759883976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549846#discussion_r3776018105
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/libreqos.nix b/nixos/modules/services/networking/libreqos.nix
> @@ -0,0 +1,181 @@
> [...]
> +        message = "services.libreqos.settings must contain exactly one of the `bridge` or `single_interface` sections";
> +      }
> +    ];
> +
> +    services.libreqos.settings = {
> +      version = "1.5"; # must be 1.5
> +      lqos_directory = "/var/lib/libreqos";
> +      node_id = lib.mkDefault (builtins.hashString "sha256" config.networking.fqdnOrHostName);

https://github.com/NixOS/nixpkgs/blob/9f78f44a87948854445dae0b6bf82b2e87e4efb5/nixos/modules/tasks/filesystems/zfs.nix#L673
