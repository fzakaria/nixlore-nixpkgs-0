From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitoxide: set meta.mainProgram = "gix"
Date: Wed, 12 Nov 2025 09:17:41 +0000
Message-ID: <460419.rc2517530778@nixpkgs.nixlore.dev>
In-Reply-To: <460419.rc2511952047@nixpkgs.nixlore.dev>
References: <460419@nixpkgs.nixlore.dev> <460419.rc2511952047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460419#discussion_r2517530778
X-GitHub-Login: GaetanLepage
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

It is perfectly fine to use `mainProgram` when there are multiple binaries. The question is: Is there an obvious "main" one?

For instance, in the case of `coreutils`, there is no one obvious "main program", so it should not set it. Indeed, it would not make sense to do `nix run nixpkgs#coreutils`.
However, in `git`'s case, there clearly is a "main program", which is `git`. So it makes sense to set `meta.mainProgram`.
