From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] various: lib usage improvements - prefer `removeAttrs` over `filterAttrs`
Date: Mon, 27 Oct 2025 09:48:48 +0000
Message-ID: <455787.rc2465030843@nixpkgs.nixlore.dev>
In-Reply-To: <455787.r3382634142@nixpkgs.nixlore.dev>
References: <455787@nixpkgs.nixlore.dev> <455787.r3382634142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455787#discussion_r2465030843
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nix-flakes.nix b/nixos/modules/config/nix-flakes.nix
> @@ -98,7 +98,11 @@ in
>                        type = "path";
>                        path = config.flake.outPath;
>                      }
> -                    // filterAttrs (n: _: n == "lastModified" || n == "rev" || n == "narHash") config.flake
> +                    // removeAttrs config.flake [

This is wrong. Logic inverted
