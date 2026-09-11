From: "MysteryBlokHed" <MysteryBlokHed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turingplus: add bootstrap test to `passthru.tests`
Date: Fri, 11 Sep 2026 02:05:01 +0000
Message-ID: <557764.rc3985290229@nixpkgs.nixlore.dev>
In-Reply-To: <557764.rc3984229553@nixpkgs.nixlore.dev>
References: <557764@nixpkgs.nixlore.dev> <557764.rc3984229553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557764#discussion_r3985290229
X-GitHub-Login: MysteryBlokHed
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

Whoops, I never noticed that. Fixed
