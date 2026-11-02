From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] julia_110: 1.10.12 -> 1.10.14
Date: Mon, 02 Nov 2026 08:47:44 +0000
Message-ID: <582143.patch.dd67aee356ff@nixpkgs.nixlore.dev>
In-Reply-To: <582143@nixpkgs.nixlore.dev>
References: <582143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582143/commits/dd67aee356ff15bf4c6cb884da4f79d09e6d2e8d
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream includes the glibc longjmp pointer mangling stackwalk patch now

apply the curl cd2nroff perl shebang fix on 1.10 as well, probably the
same logic from 1.11+ branches was backported to 1.10

also drop the obsolete 1.10.12 curl version from knownVulnerabilities
---
 pkgs/development/compilers/julia/default.nix | 13 +++----------
 pkgs/development/compilers/julia/generic.nix | 14 +++++++++-----
 2 files changed, 12 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/compilers/julia/default.nix b/pkgs/development/compilers/julia/default.nix
index 0b4bd7270ebd..238e835734fa 100644
--- a/pkgs/development/compilers/julia/default.nix
+++ b/pkgs/development/compilers/julia/default.nix
@@ -77,10 +77,10 @@ in
   julia_110 = wrapJulia (
     callPackage
       (import ./generic.nix {
-        version = "1.10.12";
-        hash = "sha256-KIFenIPyMWflO9SnnAhea5VHrigIrLI0FatcVYqFzuw=";
+        version = "1.10.14";
+        hash = "sha256-dwFSM8jHZ7qhaeKjJJOadofG5BjVlokQKskjzyRJopk=";
         knownVulnerabilities = [
-          "Julia 1.10 vendors outdated security dependencies (MbedTLS 2.28.10, curl 8.4.0 in Julia 1.10.12, curl 8.7.1 in Julia 1.10.13). See https://julialang.org/downloads/."
+          "Julia 1.10 vendors outdated security dependencies (MbedTLS 2.28.10, curl 8.7.1). See https://julialang.org/downloads/."
         ];
         patches = [
           # Revert https://github.com/JuliaLang/julia/pull/55354
@@ -91,13 +91,6 @@ in
             revert = true;
             hash = "sha256-gXC3LE3AuHMlSdA4dW+rbAhJpSB6ZMaz9X1qrHDPX7Y=";
           })
-          # stackwalk: derive glibc longjmp pointer mangling
-          # https://github.com/JuliaLang/julia/pull/62775
-          # Probably not needed after the next release on this branch (1.10.13+)
-          (fetchpatch2 {
-            url = "https://github.com/JuliaLang/julia/commit/cf08907c8fc7ffc64dc664e2dd7469707824b601.patch?full_index=1";
-            hash = "sha256-1Dq5gEo+MiBoIZq8xBHNONwDrwLLQ3Yr6qQh6EJKCCQ=";
-          })
         ];
       })
       {
diff --git a/pkgs/development/compilers/julia/generic.nix b/pkgs/development/compilers/julia/generic.nix
index ba50e0f70de0..1ce1a561f986 100644
--- a/pkgs/development/compilers/julia/generic.nix
+++ b/pkgs/development/compilers/julia/generic.nix
@@ -105,11 +105,15 @@ stdenv.mkDerivation rec {
   postPatch = ''
     patchShebangs .
   ''
-  + lib.optionalString (lib.versionAtLeast version "1.11") ''
-    substituteInPlace deps/curl.mk \
-      --replace-fail 'jxf $(notdir $<)' \
-                     'jxf $(notdir $<) && sed -i "s|/usr/bin/env perl|${lib.getExe buildPackages.perl}|" curl-$(CURL_VER)/scripts/cd2nroff'
-  ''
+  +
+    # curl's cd2nroff script is invoked with a `#!/usr/bin/env perl` shebang after
+    # its source is extracted, so `patchShebangs` can't reach it; fix it up during
+    # the extraction step itself.
+    ''
+      substituteInPlace deps/curl.mk \
+        --replace-fail 'jxf $(notdir $<)' \
+                       'jxf $(notdir $<) && sed -i "s|/usr/bin/env perl|${lib.getExe buildPackages.perl}|" curl-$(CURL_VER)/scripts/cd2nroff'
+    ''
   + lib.optionalString (lib.versionOlder version "1.12") ''
     substituteInPlace deps/tools/common.mk \
       --replace-fail "CMAKE_COMMON := " "CMAKE_COMMON := ${lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.10"} "
