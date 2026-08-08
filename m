From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/util-linux: add tests
Date: Sat, 08 Aug 2026 21:23:25 +0000
Message-ID: <470137.rc3741680622@nixpkgs.nixlore.dev>
In-Reply-To: <470137.patch.96d5cca107d9@nixpkgs.nixlore.dev>
References: <470137@nixpkgs.nixlore.dev> <470137.patch.96d5cca107d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470137#discussion_r3741680622
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/util-linux.nix b/nixos/tests/util-linux.nix
> @@ -0,0 +1,103 @@
> [...]
> +          pkgs.util-linux
> +          pkgs.which
> +        ];
> +
> +        preCheck = ''
> +          patchShebangs tests
> +
> +          sed -i "s|#!/bin/bash|#!${pkgs.bash}/bin/bash|" tests/ts/mount/special

Can we include this in the package preCheck so we can drop it? Shouldn't affect anything there, right?
