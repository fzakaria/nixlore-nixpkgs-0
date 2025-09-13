From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/eduvpn: init
Date: Sat, 13 Sep 2025 11:31:59 +0000
Message-ID: <442485.rc2346429783@nixpkgs.nixlore.dev>
In-Reply-To: <442485.rc2346372278@nixpkgs.nixlore.dev>
References: <442485@nixpkgs.nixlore.dev> <442485.rc2346372278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442485#discussion_r2346429783
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/eduvpn.nix b/nixos/modules/programs/eduvpn.nix
> @@ -0,0 +1,52 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];
> +    programs.openvpn3.enable = true; # eduVPN won't function without an OpenVPN client
> +    networking.firewall.checkReversePath = false; # otherwise Wiregaurd VPNs won't work (eduVPN has multiple types of VPNs)

Bit of a nitpick indeed, but you're right. Let me add a conditional
