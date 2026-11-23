From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/amazon-image: optional erofs Nix store and ESP size
Date: Mon, 23 Nov 2026 08:24:30 +0000
Message-ID: <590219.rc4663344260@nixpkgs.nixlore.dev>
In-Reply-To: <590219.patch.9ea821f205a0@nixpkgs.nixlore.dev>
References: <590219@nixpkgs.nixlore.dev> <590219.patch.9ea821f205a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590219#discussion_r4663344260
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
> @@ -528,12 +542,12 @@ in
> [...]
> -            CompressionLevel = 9;
> +            Compression = cfg.storeCompression;
>              # Nix creates it on start, which fails on a read-only store.
>              MakeDirectories = "/.links";
> -          };
> +          }
> +          # Higher levels take several times as long and save a few percent.
> +          // lib.optionalAttrs (cfg.storeCompression == "zstd") { CompressionLevel = 9; };

`mkIf/mkMerge?`
