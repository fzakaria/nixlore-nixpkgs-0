From: "leafblowersama" <leafblowersama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-jellyfin-exporter: init 1.4.0
Date: Sun, 12 Apr 2026 17:06:11 +0000
Message-ID: <505978.rc3069809055@nixpkgs.nixlore.dev>
In-Reply-To: <505978.rc3068847187@nixpkgs.nixlore.dev>
References: <505978@nixpkgs.nixlore.dev> <505978.rc3068847187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505978#discussion_r3069809055
X-GitHub-Login: leafblowersama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-jellyfin-exporter/package.nix b/pkgs/by-name/pr/prometheus-jellyfin-exporter/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +      description = "Prometheus exporter for Jellyfin";
> +      homepage = "https://github.com/rebelcore/jellyfin_exporter";
> +      license = lib.licenses.asl20;
> +      maintainers = with lib.maintainers; [ zaz ];
> +      mainProgram = "jellyfin_exporter";
> +    };
> +  };
> +  testpkg = buildGoModule (baseAttrs // { buildTestBinaries = true; });

Uuuh-uh, and this does apparently generate a mass rebuild and CI does not like.

Given that, I'd prefer to revert to my previous iteration really, and make that buildTestBinaries change in another PR, then patch this package def later. What do you think ?
