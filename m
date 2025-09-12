From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/16] pkgs/top-level/metrics.nix: use stdenvNoCC.mkDerivation instead of runCommand
Date: Fri, 12 Sep 2025 21:10:57 +0000
Message-ID: <442477.patch.f87776bd7c3c@nixpkgs.nixlore.dev>
In-Reply-To: <442477@nixpkgs.nixlore.dev>
References: <442477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442477/commits/f87776bd7c3cc67de6155ed8c9fd32ebda4bfdb0
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/metrics.nix | 45 ++++++++++++++++++++++++--------------
 1 file changed, 29 insertions(+), 16 deletions(-)

diff --git a/pkgs/top-level/metrics.nix b/pkgs/top-level/metrics.nix
index c6ff0f349313..5670dda5383c 100644
--- a/pkgs/top-level/metrics.nix
+++ b/pkgs/top-level/metrics.nix
@@ -1,25 +1,35 @@
 { nixpkgs, pkgs }:
 
-with pkgs;
-
-runCommand "nixpkgs-metrics"
-  {
-    nativeBuildInputs =
-      with pkgs.lib;
-      map getBin [
-        nix
-        time
-        jq
-      ];
-    # see https://github.com/NixOS/nixpkgs/issues/52436
-    #requiredSystemFeatures = [ "benchmark" ]; # dedicated `t2a` machine, by @vcunat
-  }
-  ''
+let
+  inherit (pkgs) lib stdenvNoCC;
+in
+
+stdenvNoCC.mkDerivation {
+  name = "nixpkgs-metrics";
+
+  nativeBuildInputs = map lib.getBin [
+    pkgs.nix
+    pkgs.time
+    pkgs.jq
+  ];
+
+  # see https://github.com/NixOS/nixpkgs/issues/52436
+  #requiredSystemFeatures = [ "benchmark" ]; # dedicated `t2a` machine, by @vcunat
+
+  unpackPhase = ''
+    runHook preUnpack
+
     export NIX_STORE_DIR=$TMPDIR/store
     export NIX_STATE_DIR=$TMPDIR/state
     export NIX_PAGER=
     nix-store --init
 
+    runHook postUnpack
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/nix-support
     touch $out/nix-support/hydra-build-products
 
@@ -83,4 +93,7 @@ runCommand "nixpkgs-metrics"
 
     lines=$(find ${nixpkgs} -name "*.nix" -type f | xargs cat | wc -l)
     echo "loc $lines" >> $out/nix-support/hydra-metrics
-  ''
+
+    runHook postInstall
+  '';
+}
