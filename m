From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdk{8,11,17,23,24}: always enable __structuredAttrs; cleanup
Date: Wed, 23 Jul 2025 13:31:01 +0000
Message-ID: <425773.rc2225628020@nixpkgs.nixlore.dev>
In-Reply-To: <425773.patch.1bc0ebeb6708@nixpkgs.nixlore.dev>
References: <425773@nixpkgs.nixlore.dev> <425773.patch.1bc0ebeb6708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425773#discussion_r2225628020
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
> @@ -593,43 +569,23 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -      if atLeast11 then
> -        ''
> -          # Propagate the setJavaClassPath setup hook so that any package
> -          # that depends on the JDK has $CLASSPATH set up properly.
> -          mkdir -p $out/nix-support
> -          #TODO or printWords?  cf https://github.com/NixOS/nixpkgs/pull/27427#issuecomment-317293040
> -          echo -n "${setJavaClassPath}" > $out/nix-support/propagated-build-inputs
> -        ''

This is automatically set based on `propagatedBuildInputs`
