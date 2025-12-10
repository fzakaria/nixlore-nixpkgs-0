From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: Fix cross
Date: Wed, 10 Dec 2025 13:41:23 +0000
Message-ID: <469584.rc2606709359@nixpkgs.nixlore.dev>
In-Reply-To: <469584.patch.61043c3ab421@nixpkgs.nixlore.dev>
References: <469584@nixpkgs.nixlore.dev> <469584.patch.61043c3ab421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469584#discussion_r2606709359
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -176,7 +176,7 @@ let
>            overrideCC llvmPackages.stdenv (
>              llvmPackages.stdenv.cc.override {
>                # LLVM bintools are not used by default, but are needed to make -flto work below.
> -              bintools = llvmPackages.bintools;
> +              bintools = buildPackages.llvmPackages.bintools;

Not sure whether it makes much practical difference, but this should match the `llvmPackages = llvmPackages_20` just above, right?
