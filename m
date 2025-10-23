From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bentopdf: init at 1.11.2, nixos/bentopdf: init
Date: Thu, 23 Oct 2025 11:54:50 +0000
Message-ID: <454213.rc2454872141@nixpkgs.nixlore.dev>
In-Reply-To: <454213.patch.6661d2fcc798@nixpkgs.nixlore.dev>
References: <454213@nixpkgs.nixlore.dev> <454213.patch.6661d2fcc798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454213#discussion_r2454872141
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bentopdf.nix b/nixos/modules/services/web-apps/bentopdf.nix
> @@ -0,0 +1,83 @@
> [...]
> +      description = "The port to listen on.";
> +    };
> +
> +    openFirewall = lib.mkOption {
> +      type = lib.types.bool;
> +      default = true;
> +      description = "Open the port nginx is listening on for bentopdf.";
> +    };

This is confusing. If nginx is normally configured it listens on 80 and 443. At least 80 is required for acme to properly work. We should stick to that
