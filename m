From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdudaemon: init at 1.1.1
Date: Wed, 22 Apr 2026 15:39:00 +0000
Message-ID: <499230.rc3125139827@nixpkgs.nixlore.dev>
In-Reply-To: <499230.patch.9508002438eb@nixpkgs.nixlore.dev>
References: <499230@nixpkgs.nixlore.dev> <499230.patch.9508002438eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499230#discussion_r3125139827
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/pdudaemon.nix b/nixos/modules/services/hardware/pdudaemon.nix
> @@ -0,0 +1,144 @@
> [...]
> +      emantor
> +    ];
> +  };
> +
> +  options = {
> +    services.pdudaemon = {
> +      enable = lib.mkEnableOption "PDUDaemon";
> +

```suggestion

      package = lib.mkPackageOption pkgs "pdudaemon" { };

```

IMHO good practice to always expose the package via an option. Also makes it easier when initially diving into a module because you don't have to dig as deep when trying to match the corresponding module and package.
