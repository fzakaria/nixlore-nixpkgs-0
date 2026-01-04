From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-js: fix build by pinning to gcc14
Date: Sun, 04 Jan 2026 15:11:03 +0000
Message-ID: <476867.rc2659730374@nixpkgs.nixlore.dev>
In-Reply-To: <476867.patch.22d08e2cb892@nixpkgs.nixlore.dev>
References: <476867@nixpkgs.nixlore.dev> <476867.patch.22d08e2cb892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476867#discussion_r2659730374
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protoc-gen-js/package.nix b/pkgs/by-name/pr/protoc-gen-js/package.nix
> @@ -1,13 +1,20 @@
> [...]
>    cctools,
>  }:
>  
> -buildBazelPackage rec {
> +let
> +  # fails to build with gcc15, see https://github.com/NixOS/nixpkgs/issues/475586
> +  buildBazelPackage' = buildBazelPackage.override {
> +    stdenv = gcc14Stdenv;

Should only override on `stdenv.cc.isGNU`
