From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rsshub: init module
Date: Fri, 27 Mar 2026 18:08:36 +0000
Message-ID: <495256.rc3002464183@nixpkgs.nixlore.dev>
In-Reply-To: <495256.patch.74b66f785b29@nixpkgs.nixlore.dev>
References: <495256@nixpkgs.nixlore.dev> <495256.patch.74b66f785b29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495256#discussion_r3002464183
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rsshub.nix b/nixos/modules/services/web-apps/rsshub.nix
> @@ -0,0 +1,137 @@
> [...]
> +            description = "Listen to any address";
> +            apply = x: if x then "1" else "0";
> +          };
> +          PORT = lib.mkOption {
> +            type = lib.types.port;
> +            default = 12000;
> +            description = "Listen on port.";
> +            apply = toString;

interesting to see, but i havent seen `apply` method anywhere else. the problem is that if i want to set a custom setting with int or bool value, it wont convert automatically
