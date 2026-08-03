From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swig: fix cross-compilation
Date: Mon, 03 Aug 2026 00:34:43 +0000
Message-ID: <544392.c5161137237@nixpkgs.nixlore.dev>
In-Reply-To: <544392@nixpkgs.nixlore.dev>
References: <544392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544392#issuecomment-5161137237
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason this works is because if we don't put `pcre2` into `nativeBuildInputs` but rather into the environment variable, it will pull the `pcre2` from the target platform instead of the host platform. The code below will basically do the same thing (I'm not really sure if that's the proper way to do this though, your way is probably more common). **Might be good to mention that you need the target binary from `pcre2` for linking to work properly if we go with the environment variable approach.**

```patch
diff --git a/pkgs/by-name/sw/swig/package.nix b/pkgs/by-name/sw/swig/package.nix
index 7b7b7e01a8f3..4e2f4c25bc75 100644
--- a/pkgs/by-name/sw/swig/package.nix
+++ b/pkgs/by-name/sw/swig/package.nix
@@ -7,6 +7,7 @@
   libtool,
   bison,
   pcre2,
+  buildPackages,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -26,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     automake
     libtool
     bison
-    pcre2
+    buildPackages.targetPackages.pcre2
   ];
   buildInputs = [ pcre2 ];
```
