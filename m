From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] boost: HACK: Force -mx32 -march=... on x32
Date: Sat, 20 Jun 2026 14:27:20 +0000
Message-ID: <533626.patch.9b2f59549b3c@nixpkgs.nixlore.dev>
In-Reply-To: <533626@nixpkgs.nixlore.dev>
References: <533626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533626/commits/9b2f59549b3c1eb8fd164547c512af0c2bff956c
X-GitHub-Login: zwang20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The boost-build scripts really want to pass -m32 -march=i686. Add a
NIX_CFLAGS_COMPILE to override those.
---
 pkgs/development/libraries/boost/generic.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
index 2c5bcf0c7c0e..b63ce812bff5 100644
--- a/pkgs/development/libraries/boost/generic.nix
+++ b/pkgs/development/libraries/boost/generic.nix
@@ -110,7 +110,9 @@ let
             (stdenv.hostPlatform.isMips && lib.versionAtLeast version "1.79")
         )
         [
-          "address-model=${toString stdenv.hostPlatform.parsed.cpu.bits}"
+          "address-model=${
+            if stdenv.hostPlatform.isILP32 then "32" else toString stdenv.hostPlatform.parsed.cpu.bits
+          }"
           "architecture=${
             if stdenv.hostPlatform.isMips64 then
               if lib.versionOlder version "1.78" then "mips1" else "mips"
@@ -141,6 +143,8 @@ let
               "o32"
             else if stdenv.hostPlatform.isMips64n64 then
               "n64"
+            else if stdenv.hostPlatform.isX32 then
+              "x32"
             else
               "sysv"
           }"
@@ -347,6 +351,13 @@ stdenv.mkDerivation {
     # copyPkgconfigItems will substitute these in the pkg-config file
     includedir = "${placeholder "dev"}/include";
     libdir = "${placeholder "out"}/lib";
+  }
+  // lib.optionalAttrs stdenv.hostPlatform.isX32 {
+    # Boost build scripts want to pass -march=i686 and -m32, but that's wrong on X32
+    # https://salsa.debian.org/debian/boost/-/commit/268eacc3da80e26f3a1f13d5cf42e6e560c985e6
+    NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isX32 "-mx32 -march=${
+      stdenv.hostPlatform.gcc.arch or "x86-64"
+    }";
   };
 
   pkgconfigItems = [
