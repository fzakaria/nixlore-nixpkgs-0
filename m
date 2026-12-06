From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mantle: init at 0.0.21
Date: Sun, 06 Dec 2026 11:05:39 +0000
Message-ID: <595357.rc4816448778@nixpkgs.nixlore.dev>
In-Reply-To: <595357.patch.c500d71815f6@nixpkgs.nixlore.dev>
References: <595357@nixpkgs.nixlore.dev> <595357.patch.c500d71815f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595357#discussion_r4816448778
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/mantle.nix b/nixos/modules/programs/mantle.nix
> @@ -0,0 +1,24 @@
> [...]
> +    enable = lib.mkEnableOption "Mantle, a desktop application for controlling LIFX smart lights";
> +
> +    package = lib.mkPackageOption pkgs "mantle" { };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];
> +    networking.firewall.allowedUDPPorts = [ 56700 ];

According to some resources port 56700 should also be open for TCP. 

https://community.hubitat.com/t/lifx-local-control/4023/589?page=30

If you double checked UDP is sufficient, fair enough
