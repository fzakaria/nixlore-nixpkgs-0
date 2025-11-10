From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitoxide: set meta.mainProgram = "gix"
Date: Mon, 10 Nov 2025 23:19:49 +0000
Message-ID: <460419.rc2512298376@nixpkgs.nixlore.dev>
In-Reply-To: <460419.rc2511952047@nixpkgs.nixlore.dev>
References: <460419@nixpkgs.nixlore.dev> <460419.rc2511952047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460419#discussion_r2512298376
X-GitHub-Login: 9999years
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

Doesn't work with `nix run`, which has no way to select a binary other than the `mainProgram` or one with the same name as the attribute.
