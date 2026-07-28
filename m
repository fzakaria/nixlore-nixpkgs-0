From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Nominatim import / replicate / update mechanism
Date: Tue, 28 Jul 2026 10:18:12 +0000
Message-ID: <536923.rc3664685227@nixpkgs.nixlore.dev>
In-Reply-To: <536923.rc3600996940@nixpkgs.nixlore.dev>
References: <536923@nixpkgs.nixlore.dev> <536923.rc3600996940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536923#discussion_r3664685227
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/nominatim.nix b/nixos/modules/services/search/nominatim.nix
> @@ -72,6 +73,89 @@ in
> [...]
> +              example = "https://planet.openstreetmap.org/replication/hour";
> +            };
> +          };
> +        }
> +      );
> +    };
> +
> +    updates = {

I agree in principle, and I tried to figure out a way to make this work. But because `maps` can have multiple maps set, it's really `maps.*`, which means `maps.updates` is taken, as it could be the name of a map.
