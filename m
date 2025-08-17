From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tests: run more of them in ci and hydra
Date: Sun, 17 Aug 2025 16:25:18 +0000
Message-ID: <428706.rc2280941141@nixpkgs.nixlore.dev>
In-Reply-To: <428706.patch.4a79d7eb6db0@nixpkgs.nixlore.dev>
References: <428706@nixpkgs.nixlore.dev> <428706.patch.4a79d7eb6db0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428706#discussion_r2280941141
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

I don't think we can actually do this recursion, because:
- This takes too many resources to Eval, and
- some of these use "variants" (pkgsLLVM, etc.), which are disabled for CI. The long-term goal is to not allow any variants used within nixpkgs.
