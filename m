From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ghostfolio: init
Date: Tue, 10 Nov 2026 03:23:47 +0000
Message-ID: <583440.rc4520771532@nixpkgs.nixlore.dev>
In-Reply-To: <583440.patch.60ddd7d4ebe4@nixpkgs.nixlore.dev>
References: <583440@nixpkgs.nixlore.dev> <583440.patch.60ddd7d4ebe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583440#discussion_r4520771532
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ghostfolio.nix b/nixos/modules/services/web-apps/ghostfolio.nix
> @@ -0,0 +1,204 @@
> [...]
> +      description = "Address on which Ghostfolio listens.";
> +    };
> +
> +    port = lib.mkOption {
> +      type = lib.types.port;
> +      default = 3333;
> +      description = "Port on which Ghostfolio listens.";
> +    };

Could we use a submodule for `settings` and define `settings.PORT` directly, rather than introducing a separate `port` option? This would avoid having two sources of truth and align with [RFC 42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md).
