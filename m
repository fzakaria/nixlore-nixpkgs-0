From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: fix executables built for ghcjs
Date: Mon, 13 Oct 2025 11:19:39 +0000
Message-ID: <451527.rc2426017081@nixpkgs.nixlore.dev>
In-Reply-To: <451527.patch.cac97ad6f645@nixpkgs.nixlore.dev>
References: <451527@nixpkgs.nixlore.dev> <451527.patch.cac97ad6f645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451527#discussion_r2426017081
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -239,6 +239,10 @@
>            hash = "sha256-sb+AHdkGkCu8MW0xoQIpD5kEc0zYX8udAMDoC+TWc0Q=";
>          })
>        ]
> +      ++ lib.optionals stdenv.targetPlatform.isGhcjs [

Can you make this patch unconditional in a PR to staging so that it is correctly updated/removed when updating GHC?
