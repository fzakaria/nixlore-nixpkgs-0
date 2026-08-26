From: "RafaelKr" <RafaelKr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netbird: init combined server module
Date: Wed, 26 Aug 2026 15:28:10 +0000
Message-ID: <556734.rc3864290442@nixpkgs.nixlore.dev>
In-Reply-To: <556734.rc3863459177@nixpkgs.nixlore.dev>
References: <556734@nixpkgs.nixlore.dev> <556734.rc3863459177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556734#discussion_r3864290442
X-GitHub-Login: RafaelKr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird/combined.nix b/nixos/modules/services/networking/netbird/combined.nix
> @@ -0,0 +1,211 @@
> [...]
> +
> +    environmentFiles = lib.mkOption {
> +      type = lib.types.listOf lib.types.path;
> +      description = "Environment files";
> +      default = [ ];
> +    };
> +
> +    openSTUNPorts = lib.mkEnableOption "Open firewall ports for STUN";

Yes, same for me. I think this is only required if running a horizontally scaled deployment (multiple servers). But we should still provide a clean options interface for that.
