From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper, gcc, gnat, gnat-bootstrap: fix GCC 13 and GNAT 13/14/15 builds on darwin
Date: Sun, 24 May 2026 05:34:09 +0000
Message-ID: <522847.rc3293951084@nixpkgs.nixlore.dev>
In-Reply-To: <522847.patch.481208bdff2d@nixpkgs.nixlore.dev>
References: <522847@nixpkgs.nixlore.dev> <522847.patch.481208bdff2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522847#discussion_r3293951084
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3842,9 +3842,12 @@ with pkgs;
> [...]
> -          && stdenv.buildPlatform.isx86_64
>          then
> -          overrideCC stdenv gnat-bootstrap14
> +          stdenv.override {
> +            cc = gnat-bootstrap14;
> +            allowedRequisites = null;
> +            extraBuildInputs = lib.optional stdenv.hostPlatform.isDarwin clang.cc;
> +          }

Why is this needed? what's wrong with just overriding the CC like we did before? What's gained by adding `darwin.cc`? If it's to get the clang.cc linker, like the `gccStdenv` above, I'm pretty sure we use a different linker with `gnat-bootstrap`, the one from `bintoolsDualAs`
