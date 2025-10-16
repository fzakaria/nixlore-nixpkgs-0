From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.DBI: fix gnu -> musl cross
Date: Thu, 16 Oct 2025 18:25:51 +0000
Message-ID: <452642.rc2437030777@nixpkgs.nixlore.dev>
In-Reply-To: <452642.rc2436725816@nixpkgs.nixlore.dev>
References: <452642@nixpkgs.nixlore.dev> <452642.rc2436725816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452642#discussion_r2437030777
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -9990,8 +9990,10 @@ with self;
> [...]
>      };
>  
> -    env = lib.optionalAttrs stdenv.cc.isGNU {
> -      NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
> +    env = {
> +      NIX_CFLAGS_COMPILE =
> +        lib.optionalString stdenv.cc.isGNU "-Wno-error=incompatible-pointer-types"
> +        + lib.optionalString stdenv.hostPlatform.isMusl " -Doff64_t=off_t";

Indeed it is.  With the following diff it builds, and is now using the right perl, but the tests fail because it seems like the wrong perl is still being linked:

```diff
diff --git i/pkgs/development/perl-modules/generic/default.nix w/pkgs/development/perl-modules/generic/default.nix
index 566129a5f00c..e28b606f0cf9 100644
--- i/pkgs/development/perl-modules/generic/default.nix
+++ w/pkgs/development/perl-modules/generic/default.nix
@@ -60,7 +60,7 @@ lib.throwIf (attrs ? name)
           buildInputs = buildInputs ++ [ perl ];
           nativeBuildInputs =
             nativeBuildInputs
-            ++ (if !(stdenv.buildPlatform.canExecute stdenv.hostPlatform) then [ perl.mini ] else [ perl ]);
+            ++ (if !(stdenv.buildPlatform.canExecute stdenv.hostPlatform) then [ perl.mini ] else [ perl.__spliced.hostTarget or perl ]);
 
           inherit
             outputs
```
