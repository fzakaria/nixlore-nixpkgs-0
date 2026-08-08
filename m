From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] kdePackages.kdenlive: add darwin support
Date: Sat, 08 Aug 2026 21:56:12 +0000
Message-ID: <550592.rc3741751804@nixpkgs.nixlore.dev>
In-Reply-To: <550592.patch.1119fa77ebfc@nixpkgs.nixlore.dev>
References: <550592@nixpkgs.nixlore.dev> <550592.patch.1119fa77ebfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550592#discussion_r3741751804
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/frameworks/kdoctools/default.nix b/pkgs/kde/frameworks/kdoctools/default.nix
> @@ -5,22 +5,36 @@
> [...]
> +    extraPropagatedBuildInputs = [
> +      perl
> +      perlPackages.URI
> +    ];
> +
> +    meta.platforms = lib.platforms.unix;
> +  }
> +  // lib.optionalAttrs stdenv.hostPlatform.isDarwin {

This should really be unconditionalized, and may be easier to do as a patch instead of this awful quadruple-escaped incantation
