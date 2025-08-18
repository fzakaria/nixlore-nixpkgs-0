From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tests: run more of them in ci and hydra
Date: Mon, 18 Aug 2025 15:49:32 +0000
Message-ID: <428706.rc2282796723@nixpkgs.nixlore.dev>
In-Reply-To: <428706.rc2280941141@nixpkgs.nixlore.dev>
References: <428706@nixpkgs.nixlore.dev> <428706.rc2280941141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428706#discussion_r2282796723
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/cross/default.nix b/pkgs/test/cross/default.nix
> @@ -176,43 +176,43 @@ let
> [...]
> -    pkgs.pkgsCross.aarch64-multiplatform.qutebrowser-qt5
> -    pkgs.pkgsCross.aarch64-multiplatform.firefox
> -
> -    # Uses pkgsCross.riscv64-embedded; see https://github.com/NixOS/nixpkgs/issues/267859
> -    pkgs.spike
> -  ];
> -
> +  sanity = lib.recurseIntoAttrs (

This was introduced in https://github.com/NixOS/nixpkgs/pull/243321.

Using them via ofborg still potentially makes sense, right? I'm not sure whether that's possible without `recurseIntoAttrs`, though. Now I wonder how `recurseForDerivations` behaves exactly - what happens when I do `nix-build -A tests.cross.sanity` and the `sanity` attrset does **not** have `recurseForDerivations` set? Would it still go through that attrset, because I specified it explicitly or would this already require the recurse attribute?
