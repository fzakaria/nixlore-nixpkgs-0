From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/umap: init
Date: Mon, 28 Sep 2026 14:13:18 +0000
Message-ID: <462231.rc4123167242@nixpkgs.nixlore.dev>
In-Reply-To: <462231.patch.1567e2ab71ee@nixpkgs.nixlore.dev>
References: <462231@nixpkgs.nixlore.dev> <462231.patch.1567e2ab71ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462231#discussion_r4123167242
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/umap.nix b/nixos/modules/services/web-apps/umap.nix
> @@ -0,0 +1,528 @@
> [...]
> +      example = "0.0.0.0";
> +      description = "The host name or IP address the server should listen on.";
> +    };
> +    port = lib.mkOption {
> +      type = types.nullOr types.port;
> +      default = null;
> +      example = 9090;
> +      description = "The port Umap listens on. Leave unset to use the unix socket at ${unixSocket}";

I am wondering, if exposing a `readOnly` `unixSocket` option would be nice, so that it can be directly referenced?
