From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turingplus: add bootstrap test to `passthru.tests`
Date: Thu, 10 Sep 2026 22:58:04 +0000
Message-ID: <557764.rc3984229553@nixpkgs.nixlore.dev>
In-Reply-To: <557764.patch.28235d10fbd3@nixpkgs.nixlore.dev>
References: <557764@nixpkgs.nixlore.dev> <557764.patch.28235d10fbd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557764#discussion_r3984229553
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turingplus/package.nix b/pkgs/by-name/tu/turingplus/package.nix
> @@ -48,6 +49,13 @@ stdenv.mkDerivation (finalAttrs: {
>    checkFlags = [ "-C test" ];
>    checkTarget = "all";
>  
> +  # Try to compile Turing+ itself using the Nix-built version of the compiler.
> +  # Note that `turingplus.override` has to be used since `finalPackage.override`
> +  # does not exist
> +  passthru.tests.bootstrap = turingplus.override {

From pkgs/README.md:

```
The meta attribute set should always be placed last in the derivation and any other "meta"-like attribute sets like passthru should be written before it.
```
