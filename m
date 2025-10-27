From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] various: lib usage improvements - prefer `removeAttrs` over `filterAttrs`
Date: Mon, 27 Oct 2025 10:07:55 +0000
Message-ID: <455787.rc2465087615@nixpkgs.nixlore.dev>
In-Reply-To: <455787.rc2465030843@nixpkgs.nixlore.dev>
References: <455787@nixpkgs.nixlore.dev> <455787.rc2465030843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455787#discussion_r2465087615
X-GitHub-Login: h7x4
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

Dropped
