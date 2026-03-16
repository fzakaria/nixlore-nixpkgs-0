From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rsshub: init module
Date: Mon, 16 Mar 2026 13:01:27 +0000
Message-ID: <495256.rc2940237582@nixpkgs.nixlore.dev>
In-Reply-To: <495256.rc2911981130@nixpkgs.nixlore.dev>
References: <495256@nixpkgs.nixlore.dev> <495256.rc2911981130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495256#discussion_r2940237582
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rsshub.nix b/nixos/modules/services/web-apps/rsshub.nix
> @@ -0,0 +1,142 @@
> [...]
> +
> +    openFirewall = lib.mkOption {
> +      type = lib.types.bool;
> +      default = false;
> +      description = "Whether to open the firewall for the specified port.";
> +    };
> +
> +    environment = lib.mkOption {

Here's an example how I'm using this for the oncall service https://github.com/NixOS/nixpkgs/blob/e9f278faa1d0c2fc835bd331d4666b59b505a410/nixos/modules/services/web-apps/oncall.nix#L25
I really like the idea to not duplicate options into an extra nixos interface but exposing the original env variables as settings
