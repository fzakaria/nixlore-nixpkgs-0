From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matter-server: migrate to compatibility layer for matterjs-server
Date: Mon, 21 Sep 2026 13:24:38 +0000
Message-ID: <565383.rc4062530162@nixpkgs.nixlore.dev>
In-Reply-To: <565383.patch.bf100780fb44@nixpkgs.nixlore.dev>
References: <565383@nixpkgs.nixlore.dev> <565383.patch.bf100780fb44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565383#discussion_r4062530162
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/matter-server.nix b/nixos/modules/services/home-automation/matter-server.nix
> @@ -1,30 +1,40 @@
> [...]
>      };
>  
> +    vendorId = lib.mkOption {
> +      type = lib.types.int;
> +      default = 4939; # home-assistant vendor ID
> +      description = "Vendor ID to expose to the matter network.";
> +    };
> +

Why is this new option needed? It wasn't configurable before
