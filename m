From: "JakeHPark" <JakeHPark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mantle: init at 0.0.21
Date: Sun, 06 Dec 2026 11:10:58 +0000
Message-ID: <595357.rc4816466032@nixpkgs.nixlore.dev>
In-Reply-To: <595357.rc4816448778@nixpkgs.nixlore.dev>
References: <595357@nixpkgs.nixlore.dev> <595357.rc4816448778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595357#discussion_r4816466032
X-GitHub-Login: JakeHPark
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

UDP alone is sufficient, yes. I've tested it, and the developer himself has confirmed: https://github.com/samclane/mantle/issues/14#issuecomment-4566570083
