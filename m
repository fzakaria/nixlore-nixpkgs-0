From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/ncps: Add support for S3, PostgreSQL and Redis
Date: Wed, 31 Dec 2025 14:26:41 +0000
Message-ID: <475423.rc2655476032@nixpkgs.nixlore.dev>
In-Reply-To: <475423.patch.5ab49ddaa444@nixpkgs.nixlore.dev>
References: <475423@nixpkgs.nixlore.dev> <475423.patch.5ab49ddaa444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475423#discussion_r2655476032
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ncps.nix b/nixos/modules/services/networking/ncps.nix
> @@ -174,6 +208,80 @@ in
> [...]
> +                    description = ''
> +                      S3-compatible endpoint URL (e.g., s3.amazonaws.com or
> +                      minio.example.com:9000). If the endpoint starts with
> +                      http:// or https://, ncps will use the scheme to decide
> +                      if useSSL is false/true and will ignore the value set in
> +                      services.ncps.cache.storage.s3.useSSL.
> +                    '';
> +                  };

If this value is supposed to always start with `http` or `https` then it would make sense using `strMatching` as type?
