From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcl: fix cygwin build
Date: Thu, 19 Mar 2026 15:13:58 +0000
Message-ID: <495836.rc2960747286@nixpkgs.nixlore.dev>
In-Reply-To: <495836.patch.61934ea6abaa@nixpkgs.nixlore.dev>
References: <495836@nixpkgs.nixlore.dev> <495836.patch.61934ea6abaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495836#discussion_r2960747286
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/tcl/8.6.nix b/pkgs/development/interpreters/tcl/8.6.nix
> @@ -12,5 +18,7 @@ callPackage ./generic.nix (
>        url = "mirror://sourceforge/tcl/tcl${version}-src.tar.gz";
>        hash = "sha256-kcuPphdxxjwmLvtVMFm3x61nV6+lhXr2Jl5LC9wqFKU=";
>      };
> +
> +    patches = lib.optional stdenv.hostPlatform.isCygwin ./fix-cygwin-build.patch;

Does 9.0 work without the patch?
