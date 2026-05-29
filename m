From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] colmap: cleanup, fix on aarch64-linux and darwin
Date: Fri, 29 May 2026 09:17:54 +0000
Message-ID: <524173.rc3323368565@nixpkgs.nixlore.dev>
In-Reply-To: <524173.rc3323327093@nixpkgs.nixlore.dev>
References: <524173@nixpkgs.nixlore.dev> <524173.rc3323327093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524173#discussion_r3323368565
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/colmap/package.nix b/pkgs/by-name/co/colmap/package.nix
> @@ -153,21 +175,43 @@ stdenv'.mkDerivation rec {
> [...]
> +        "FindRedundantPoints3D.VaryingCoverageGain"
> +      ];
> +    in
> +    ''
> +      export GTEST_FILTER='-${lib.concatStringsSep ":" disabledTestPatterns}'
> +    ''
> +    + ''
> +      export HOME=$PWD

I tried but no. It needs to find files that are in the current directory. Otherwise it tries to remove them.
