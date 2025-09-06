From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] llvmPackages_{12,13,14,15,16,17}: drop
Date: Sat, 06 Sep 2025 10:10:07 +0000
Message-ID: <440273.rc2326788078@nixpkgs.nixlore.dev>
In-Reply-To: <440273.patch.2dac87bbdecf@nixpkgs.nixlore.dev>
References: <440273@nixpkgs.nixlore.dev> <440273.patch.2dac87bbdecf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440273#discussion_r2326788078
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
> @@ -72,64 +72,54 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    stripLen = 1;
> +    hash = "sha256-tGqXsYvUllFrPa/r/dsKVlwx5IrcJGccuR1WAtUg7/o=";
> +  })
> +  ++
> +    lib.optional (lib.versionOlder release_version "18")
> +      # Prevent a compilation error on darwin
> +      (getVersionFile "compiler-rt/darwin-targetconditionals.patch")
> +  ++ [

Here too — in fact it can even be fixed in this PR, after the 17 removal.
