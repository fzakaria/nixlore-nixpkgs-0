From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] various: unpin old GCCs
Date: Sat, 16 Aug 2025 13:03:21 +0000
Message-ID: <434139.rc2280424029@nixpkgs.nixlore.dev>
In-Reply-To: <434139.patch.3d3e80e3309a@nixpkgs.nixlore.dev>
References: <434139@nixpkgs.nixlore.dev> <434139.patch.3d3e80e3309a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434139#discussion_r2280424029
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5484,9 +5475,7 @@ with pkgs;
>    haxePackages = recurseIntoAttrs (callPackage ./haxe-packages.nix { });
>    inherit (haxePackages) hxcpp;
>  
> -  falcon = callPackage ../development/interpreters/falcon {
> -    stdenv = gcc10Stdenv;
> -  };
> +  falcon = callPackage ../development/interpreters/falcon { };

This fails to build for me on both linux and darwin. Not sure whether that's the only error, the log is very long:
```
/build/source/modules/native/feathers/math_extra/math_extra_ext.cpp:250:23: error: ordered comparison of pointer with integer zero ('Falcon::Item*' and 'int')
  250 |             if ( num1 <= 0 || ! num1->isOrdinal() || num2 <= 0 || ! num2->isOrdinal() )
      |                  ~~~~~^~~~
/build/source/modules/native/feathers/math_extra/math_extra_ext.cpp:250:59: error: ordered comparison of pointer with integer zero ('Falcon::Item*' and 'int')
  250 |             if ( num1 <= 0 || ! num1->isOrdinal() || num2 <= 0 || ! num2->isOrdinal() )
      |                                                      ~~~~~^~~~
```
(a lot of warnings about ISO C++17 not allowing register storage class specifier)
