From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] pkgs/top-level/metrics.nix: tidy, speed up, and document what's happening in this file
Date: Sun, 14 Sep 2025 10:37:14 +0000
Message-ID: <442477.rc2347247115@nixpkgs.nixlore.dev>
In-Reply-To: <442477.patch.79feab6cff53@nixpkgs.nixlore.dev>
References: <442477@nixpkgs.nixlore.dev> <442477.patch.79feab6cff53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442477#discussion_r2347247115
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/metrics.nix b/pkgs/top-level/metrics.nix
> @@ -1,25 +1,35 @@
> [...]
> +    pkgs.time
> +    pkgs.jq
> +  ];
> +
> +  # see https://github.com/NixOS/nixpkgs/issues/52436
> +  #requiredSystemFeatures = [ "benchmark" ]; # dedicated `t2a` machine, by @vcunat
> +
> +  unpackPhase = ''

I find the choice of `unpack` and `install` phases a bit odd in the first commit. It *feels* more like `configure` and `build` phases for me.
