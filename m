From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-branchless: fix build (broken by rust 1.89)
Date: Sun, 31 Aug 2025 07:14:31 +0000
Message-ID: <437517.rc2312299472@nixpkgs.nixlore.dev>
In-Reply-To: <437517.rc2312057459@nixpkgs.nixlore.dev>
References: <437517@nixpkgs.nixlore.dev> <437517.rc2312057459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437517#discussion_r2312299472
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-branchless/package.nix b/pkgs/by-name/gi/git-branchless/package.nix
> @@ -21,6 +21,21 @@ rustPlatform.buildRustPackage rec {
> [...]
> +  # - https://github.com/facebook/sapling/commit/9e27acb84605079bf4e305afb637a4d6801831ac
> +  prePatch = ''
> +    pushd ../git-branchless-*-vendor/esl01-indexedlog-*/
> +  '';
> +  patches = [
> +    ./fix-esl01-indexedlog-for-rust-1_89.patch
> +  ];
> +  postPatch = "popd";

Good idea! Fixed and force-pushed! Diff here: https://github.com/NixOS/nixpkgs/compare/5df2a2f98368774a49871d294226e299ce947de8..65fa6b9c43652ddebd5b95418cdea5b95f6136f2
