From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-spellcheck: fix build with gcc15
Date: Sun, 04 Jan 2026 16:25:39 +0000
Message-ID: <475996.rc2659775867@nixpkgs.nixlore.dev>
In-Reply-To: <475996.rc2658778634@nixpkgs.nixlore.dev>
References: <475996@nixpkgs.nixlore.dev> <475996.rc2658778634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475996#discussion_r2659775867
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-spellcheck/package.nix b/pkgs/by-name/ca/cargo-spellcheck/package.nix
> @@ -19,6 +20,8 @@ rustPlatform.buildRustPackage rec {
>  
>    nativeBuildInputs = [ rustPlatform.bindgenHook ];
>  
> +  env.NIX_CFLAGS_COMPILE = lib.optionalString (!stdenv.hostPlatform.isDarwin) "-std=gnu17";

Why not `(stdenv.cc.isGnu)`?
