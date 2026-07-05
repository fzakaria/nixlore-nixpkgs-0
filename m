From: "Adam Thompson-Sharpe" <adamthompsonsharpe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentxl: allow disabling compiler in wrapper
Date: Sun, 05 Jul 2026 00:26:17 +0000
Message-ID: <538543.patch.dad41ac31edf@nixpkgs.nixlore.dev>
In-Reply-To: <538543@nixpkgs.nixlore.dev>
References: <538543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538543/commits/dad41ac31edf388a484c27ada76355bf152f61ad
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentxl/package.nix | 29 ++++++++++++++++-------------
 1 file changed, 16 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/op/opentxl/package.nix b/pkgs/by-name/op/opentxl/package.nix
index ab1b5896ba1c..78ade6cb6f3f 100644
--- a/pkgs/by-name/op/opentxl/package.nix
+++ b/pkgs/by-name/op/opentxl/package.nix
@@ -4,6 +4,7 @@
   makeWrapper,
   opentxl-unwrapped,
   targetPackages,
+  withCompiler ? true,
 }:
 let
   inherit (targetPackages.stdenv.cc) targetPrefix;
@@ -29,19 +30,21 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/bin
 
     # Wrap compiler
-    makeWrapper ${opentxl-unwrapped}/bin/txlc \
-      $out/bin/${targetPrefix}txlc \
-      --set TXLLIB ${opentxl-unwrapped}/lib \
-      --set BUILD_TXLLIB ${opentxl-unwrapped}/lib \
-      --set TARGET_TXLLIB ${targetOpentxl}/lib \
-      --set CC ${targetPackages.stdenv.cc}/bin/${targetPrefix}cc \
-      --set OS ${opentxl-unwrapped.osOption stdenv.targetPlatform}
-    ${
-      # For convenience, if there is a target prefix, create a symlink named txlc
-      lib.optionalString (targetPrefix != "") ''
-        ln -s $out/bin/${targetPrefix}txlc $out/bin/txlc
-      ''
-    }
+    ${lib.optionalString withCompiler ''
+      makeWrapper ${opentxl-unwrapped}/bin/txlc \
+        $out/bin/${targetPrefix}txlc \
+        --set TXLLIB ${opentxl-unwrapped}/lib \
+        --set BUILD_TXLLIB ${opentxl-unwrapped}/lib \
+        --set TARGET_TXLLIB ${targetOpentxl}/lib \
+        --set CC ${targetPackages.stdenv.cc}/bin/${targetPrefix}cc \
+        --set OS ${opentxl-unwrapped.osOption stdenv.targetPlatform}
+      ${
+        # For convenience, if there is a target prefix, create a symlink named txlc
+        lib.optionalString (targetPrefix != "") ''
+          ln -s $out/bin/${targetPrefix}txlc $out/bin/txlc
+        ''
+      }
+    ''}
 
     # Wrap other scripts
     for name in txl2c txlp; do
