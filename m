From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] various: unpin old GCCs
Date: Sat, 16 Aug 2025 13:04:51 +0000
Message-ID: <434139.rc2280424383@nixpkgs.nixlore.dev>
In-Reply-To: <434139.patch.3d3e80e3309a@nixpkgs.nixlore.dev>
References: <434139@nixpkgs.nixlore.dev> <434139.patch.3d3e80e3309a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434139#discussion_r2280424383
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5800,7 +5789,6 @@ with pkgs;
>    };
>  
>    obliv-c = callPackage ../development/compilers/obliv-c {
> -    stdenv = gcc10Stdenv;
>      ocamlPackages = ocaml-ng.ocamlPackages_4_14;
>    };

Fails to build for me:

```
/nix/store/74qjr01q87nwfl0dbsr1s45p8crw3q1f-glibc-2.40-66-dev/include/stdlib.h:697:12: error: 'reallocarray' undeclared here (not in a function)
  697 |      __attribute_alloc_size__ ((2, 3))
      |            ^~~~~~~~~~~~
```
