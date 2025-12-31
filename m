From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/ncps: Add support for S3, PostgreSQL and Redis
Date: Wed, 31 Dec 2025 14:28:53 +0000
Message-ID: <475423.rc2655478679@nixpkgs.nixlore.dev>
In-Reply-To: <475423.patch.5ab49ddaa444@nixpkgs.nixlore.dev>
References: <475423@nixpkgs.nixlore.dev> <475423.patch.5ab49ddaa444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475423#discussion_r2655478679
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ncps.nix b/nixos/modules/services/networking/ncps.nix
> @@ -174,6 +208,80 @@ in
> [...]
> +                  useSSL = lib.mkOption {
> +                    type = lib.types.bool;
> +                    default = true;
> +                    description = ''
> +                      Use SSL/TLS for S3 connection (default: true). The value
> +                      is ignored if endpoint starts with a scheme (http:// or
> +                      https://).
> +                    '';

This may be dropped if we force `endpoint` to always start with `http` or `https` (see comment above).
