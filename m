From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.makeDerivation: build less temporary lists
Date: Mon, 04 May 2026 01:54:55 +0000
Message-ID: <516258.rc3179113382@nixpkgs.nixlore.dev>
In-Reply-To: <516258.patch.5338254a2892@nixpkgs.nixlore.dev>
References: <516258@nixpkgs.nixlore.dev> <516258.patch.5338254a2892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516258#discussion_r3179113382
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -398,17 +399,16 @@ let
> [...]
> +        depsBuildTargetPropagated
> +        depsHostHost
> +        depsHostHostPropagated
> +        buildInputs
> +        propagatedBuildInputs
> +        depsTargetTarget
> +        depsTargetTargetPropagated
> +      ];

Hm the additional allocations might be coming from here.
