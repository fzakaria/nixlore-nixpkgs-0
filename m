From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/incus: support bzip2, lz4 and zstd compression formats
Date: Tue, 02 Dec 2025 20:52:04 +0000
Message-ID: <466666.rc2582742608@nixpkgs.nixlore.dev>
In-Reply-To: <466666.rc2577392117@nixpkgs.nixlore.dev>
References: <466666@nixpkgs.nixlore.dev> <466666.rc2577392117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466666#discussion_r2582742608
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/incus.nix b/nixos/modules/virtualisation/incus.nix
> @@ -11,78 +11,78 @@ let
> [...]
> -        umoci
> -      ]
> -      ++ lib.optionals (lib.versionAtLeast cfg.package.version "6.11.0") [
> -        lego
> -      ]
> -      ++ lib.optionals config.security.apparmor.enable [
> -        apparmor-bin-utils
> +  path =

You changed it, so I think the onus is on you to justify why a generic path fits. :) That said, I think it's clear and explicit that this is only for the server. It won't impact the client.
