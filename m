From: "VZstless" <i@vzstless.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wolfram-engine: update to 15.0.0
Date: Mon, 26 Oct 2026 06:01:22 +0000
Message-ID: <579097.patch.fca97ea8bd2d@nixpkgs.nixlore.dev>
In-Reply-To: <579097@nixpkgs.nixlore.dev>
References: <579097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579097/commits/fca97ea8bd2d8d329bf8c89cdb3f9ce6ecaa1dc5
X-GitHub-Login: VZstless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../jupyter-kernels/wolfram/default.nix       |  8 ++-
 pkgs/by-name/wo/wolfram-engine/l10ns.nix      | 55 +++++++++++++++----
 pkgs/by-name/wo/wolfram-engine/package.nix    |  5 +-
 3 files changed, 54 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/editors/jupyter-kernels/wolfram/default.nix b/pkgs/applications/editors/jupyter-kernels/wolfram/default.nix
index 89efbb9d041e..5719d95b5ae6 100644
--- a/pkgs/applications/editors/jupyter-kernels/wolfram/default.nix
+++ b/pkgs/applications/editors/jupyter-kernels/wolfram/default.nix
@@ -1,5 +1,6 @@
 {
   callPackage,
+  lib,
   wolfram-engine,
 }:
 
@@ -11,6 +12,9 @@
 
 let
   kernel = callPackage ./kernel.nix { };
+  # Wolfram Engine ships the application icon with a version suffix, e.g.
+  # wolfram-wolframlanguage-15.0.png (see the 15.0.0 update).
+  iconVersion = lib.versions.majorMinor wolfram-engine.version;
 in
 {
   definition = {
@@ -23,7 +27,7 @@ in
       "ScriptInstall" # suppresses prompt
     ];
     language = "Wolfram Language";
-    logo32 = "${wolfram-engine}/share/icons/hicolor/32x32/apps/wolfram-wolframlanguage.png";
-    logo64 = "${wolfram-engine}/share/icons/hicolor/64x64/apps/wolfram-wolframlanguage.png";
+    logo32 = "${wolfram-engine}/share/icons/hicolor/32x32/apps/wolfram-wolframlanguage-${iconVersion}.png";
+    logo64 = "${wolfram-engine}/share/icons/hicolor/64x64/apps/wolfram-wolframlanguage-${iconVersion}.png";
   };
 }
diff --git a/pkgs/by-name/wo/wolfram-engine/l10ns.nix b/pkgs/by-name/wo/wolfram-engine/l10ns.nix
index b362e6de0594..125bb3445c2c 100644
--- a/pkgs/by-name/wo/wolfram-engine/l10ns.nix
+++ b/pkgs/by-name/wo/wolfram-engine/l10ns.nix
@@ -10,47 +10,82 @@ let
     lib.flip map
       # N.B. Versions in this list should be ordered from newest to oldest.
       [
+        {
+          version = "15.0.0";
+          lang = "en";
+          language = "English";
+          hash = "sha256-U1LR5UTbdCqa5JN3DluH4Iq7YF+KfZbZx35YVVHAMu4=";
+          installer = "WolframEngine_15_LIN.sh";
+        }
+        {
+          version = "14.3.0";
+          lang = "en";
+          language = "English";
+          hash = "sha256-hhYpzHGFkqKsqWmh22pDLPGJ0rlb+L2fYeJj3WF1Ntw=";
+          installer = "WolframEngine_14.3.0_LIN.sh";
+        }
+        {
+          version = "14.2.1";
+          lang = "en";
+          language = "English";
+          hash = "sha256-HcI3TbS+pZWiMABkfp+cdNSga9nllNWNZcB6sarsb/o=";
+          installer = "WolframEngine_14.2.1_LIN.sh";
+        }
         {
           version = "14.1.0";
           lang = "en";
           language = "English";
-          sha256 = "1kxdvm3i7nn3ws784y972h2br1n0y82kkkjvz7c5llssv6d3pgj8";
+          hash = "sha256-SL47mtlaU1rY+VvOOQXywIa8BBQneYKO5sPaE0fdrc8=";
           installer = "WolframEngine_14.1.0_LIN.sh";
         }
+        {
+          version = "14.0.0";
+          lang = "en";
+          language = "English";
+          hash = "sha256-Geh+XfpqGz+CKo9P+1OqsbW9bwFmB7LrKcY6A0BtLNo=";
+          installer = "WolframEngine_14.0.0_LINUX.sh";
+        }
         {
           version = "13.3.0";
           lang = "en";
           language = "English";
-          sha256 = "96106ac8ed6d0e221a68d846117615c14025320f927e5e0ed95b1965eda68e31";
+          hash = "sha256-lhBqyO1tDiIaaNhGEXYVwUAlMg+Sfl4O2VsZZe2mjjE=";
           installer = "WolframEngine_13.3.0_LINUX.sh";
         }
         {
           version = "13.2.0";
           lang = "en";
           language = "English";
-          sha256 = "1xvg1n64iq52jxnk9y551m5iwkkz6cxzwyw28h8d0kq36aaiky24";
+          hash = "sha256-RPgZlTIDT9AQRIJ7/jszf04eSw2l+DRtl6LgSIwNb/c=";
           installer = "WolframEngine_13.2.0_LINUX.sh";
         }
         {
           version = "13.1.0";
           lang = "en";
           language = "English";
-          sha256 = "1659kyp38a8xknic95pynx9fsgn96i8jn9lnk89pc8n6vydw1460";
+          hash = "sha256-wJDAm9/GInYTmpYmK1E0yT7tUrf+lsSinR0pNK6fqZg=";
           installer = "WolframEngine_13.1.0_LINUX.sh";
         }
         {
           version = "13.0.1";
           lang = "en";
           language = "English";
-          sha256 = "1rrxi7d51m02407k719fq829jzanh550wr810i22n3irhk8axqga";
+          hash = "sha256-6uGu0IQ5DitEBAFlDkqBVn2ZBMIuhTMPIALUUNqJPec=";
           installer = "WolframEngine_13.0.1_LINUX.sh";
         }
         {
-          version = "13.0.0";
+          version = "12.3.1";
+          lang = "en";
+          language = "English";
+          hash = "sha256-2+qIJY/ztWcIlIGZGSq0np3HqMg+vSmuAFKkVmB3KMU=";
+          installer = "WolframEngine_12.3.1_LINUX.sh";
+        }
+        {
+          version = "12.2.0";
           lang = "en";
           language = "English";
-          sha256 = "10cpwllz9plxz22iqdh6xgkxqphl9s9nq8ax16pafjll6j9kqy1q";
-          installer = "WolframEngine_13.0.0_LINUX.sh";
+          hash = "sha256-qeHPYKGSD5jY6AwJNWFGRE9NRU0ueBG4/FU2NgBZPcs=";
+          installer = "WolframEngine_12.2.0_LINUX.sh";
         }
       ]
       (
@@ -58,7 +93,7 @@ let
           version,
           lang,
           language,
-          sha256,
+          hash,
           installer,
         }:
         {
@@ -72,7 +107,7 @@ let
               https://www.wolfram.com/engine/ and add it to the nix store
               with nix-store --add-fixed sha256 <FILE>.
             '';
-            inherit sha256;
+            inherit hash;
           };
         }
       );
diff --git a/pkgs/by-name/wo/wolfram-engine/package.nix b/pkgs/by-name/wo/wolfram-engine/package.nix
index 0dcd79b98ea8..2562277ae706 100644
--- a/pkgs/by-name/wo/wolfram-engine/package.nix
+++ b/pkgs/by-name/wo/wolfram-engine/package.nix
@@ -39,8 +39,7 @@
 
 let
   l10n = import ./l10ns.nix {
-    lib = lib;
-    inherit requireFile lang;
+    inherit lib requireFile lang;
   };
   dirName = "WolframEngine";
 in
@@ -128,6 +127,8 @@ stdenv.mkDerivation rec {
     # Fix library paths
     cd $out/libexec/${dirName}/Executables
     for path in MathKernel math mcc wolfram; do
+      # mcc was removed in Wolfram Engine 15.0.0
+      [ -e "$path" ] || continue
       makeWrapper $out/libexec/${dirName}/Executables/$path $out/bin/$path --set LD_LIBRARY_PATH "${zlib}/lib:${lib.getLib stdenv.cc.cc}/lib:${libssh2}/lib:\''${LD_LIBRARY_PATH}"
     done
 
