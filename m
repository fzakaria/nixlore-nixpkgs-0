From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] garage_1: 1.2.0 -> 1.3.0, garage_2: 2.0.0 -> 2.1.0, garage_0_9: remove
Date: Tue, 16 Sep 2025 13:30:13 +0000
Message-ID: <443428.rc2352526265@nixpkgs.nixlore.dev>
In-Reply-To: <443428.patch.703829ee2089@nixpkgs.nixlore.dev>
References: <443428@nixpkgs.nixlore.dev> <443428.patch.703829ee2089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443428#discussion_r2352526265
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/garage/default.nix b/pkgs/tools/filesystems/garage/default.nix
> @@ -54,44 +47,23 @@ let
> [...]
> -        "sqlite"
>          "consul-discovery"
> -      ];
> -
> -      # To make integration tests pass, we include the optional k2v feature here,
> -      # but in buildFeatures only for version 0.8+, where it's enabled by default.
> -      # See: https://garagehq.deuxfleurs.fr/documentation/reference-manual/k2v/
> -      checkFeatures = [

We're actually testing less with this set (37 checks, versus 40 without it), so remove and default to upstream.
