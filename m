From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitoxide: set meta.mainProgram = "gix"
Date: Mon, 10 Nov 2025 20:58:52 +0000
Message-ID: <460419.rc2511952047@nixpkgs.nixlore.dev>
In-Reply-To: <460419.patch.19a34109d1de@nixpkgs.nixlore.dev>
References: <460419@nixpkgs.nixlore.dev> <460419.patch.19a34109d1de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460419#discussion_r2511952047
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitoxide/package.nix b/pkgs/by-name/gi/gitoxide/package.nix
> @@ -61,5 +61,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>        asl20
>      ];
>      maintainers = with lib.maintainers; [ syberant ];
> +    # NB: `ein` is also provided by this package, but `nix run
> +    # nixpkgs#gitoxide` doesn't work at all without this set.
> +    mainProgram = "gix";

Usually when there's more than one binary provided, adding a `meta.mainProgram` is usually not advised.

How about using: `(lib.getExe' gitoxide "gix")` ?
