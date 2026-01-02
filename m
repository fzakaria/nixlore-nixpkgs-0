From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flex: fix cross-compile with gcc 15
Date: Fri, 02 Jan 2026 06:09:13 +0000
Message-ID: <475599.rc2656903345@nixpkgs.nixlore.dev>
In-Reply-To: <475599.rc2655647067@nixpkgs.nixlore.dev>
References: <475599@nixpkgs.nixlore.dev> <475599.rc2655647067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475599#discussion_r2656903345
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/flex/default.nix b/pkgs/development/tools/parsing/flex/default.nix
> @@ -30,7 +30,14 @@ stdenv.mkDerivation rec {
> [...]
> -  ];
> +  ]
> +  ++ (lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
> +    (fetchurl {
> +      name = "gcc-15.patch";
> +      url = "https://github.com/westes/flex/commit/bf254c75b1e0d2641ebbd7fc85fb183f36a62ea7.patch";
> +      hash = "sha256-Bnv23M2K1Qf7pEaEz0ueSNzTCdjMTDiMm+H7JaxUISs=";
> +    })

>  TODO make unconditional next staging cycle.

I've opened a PR for this that can be merged in a few hours when this PR lands in staging. https://github.com/NixOS/nixpkgs/pull/476135
