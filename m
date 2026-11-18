From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arcanist: do not use makeFlagsArray, clean up
Date: Wed, 18 Nov 2026 15:45:40 +0000
Message-ID: <589967.patch.afaa5a27dcb9@nixpkgs.nixlore.dev>
In-Reply-To: <589967@nixpkgs.nixlore.dev>
References: <589967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589967/commits/afaa5a27dcb9249bb410fbee232c4cfd911f77d3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With __structuredAttrs, makeFlags is the (only) array that should be used.

With the proper structure in place, we can use more of the default build/install phases.
---
 pkgs/by-name/ar/arcanist/package.nix | 30 +++++++++++++++++-----------
 1 file changed, 18 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ar/arcanist/package.nix b/pkgs/by-name/ar/arcanist/package.nix
index 287a40c7d53c..d3bd78363c3b 100644
--- a/pkgs/by-name/ar/arcanist/package.nix
+++ b/pkgs/by-name/ar/arcanist/package.nix
@@ -59,21 +59,28 @@ stdenv.mkDerivation {
 
   postPatch = lib.optionalString stdenv.hostPlatform.isAarch64 ''
     substituteInPlace support/xhpast/Makefile \
-      --replace "-minline-all-stringops" ""
+      --replace-fail "-minline-all-stringops" ""
   '';
 
-  buildPhase = ''
-    runHook preBuild
-    make cleanall -C support/xhpast $makeFlags "''${makeFlagsArray[@]}" -j $NIX_BUILD_CORES
-    make xhpast   -C support/xhpast $makeFlags "''${makeFlagsArray[@]}" -j $NIX_BUILD_CORES
-    runHook postBuild
+  makeFlags = [
+    "-C"
+    "support/xhpast"
+  ];
+
+  buildFlags = [
+    "xhpast"
+  ];
+
+  preBuild = ''
+    make "''${makeFlags[@]}" -j $NIX_BUILD_CORES cleanall
+  '';
+
+  preInstall = ''
+    mkdir -p "$out/bin" "$out/libexec"
   '';
 
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/bin $out/libexec
-    make install  -C support/xhpast $makeFlags "''${makeFlagsArray[@]}" -j $NIX_BUILD_CORES
-    make cleanall -C support/xhpast $makeFlags "''${makeFlagsArray[@]}" -j $NIX_BUILD_CORES
+  postInstall = ''
+    make "''${makeFlags[@]}" -j $NIX_BUILD_CORES cleanall
     cp -R . $out/libexec/arcanist
     ln -sf ${cacert}/etc/ssl/certs/ca-bundle.crt $out/libexec/arcanist/resources/ssl/default.pem
 
@@ -83,7 +90,6 @@ stdenv.mkDerivation {
     $out/bin/arc shell-complete --generate --
     installShellCompletion --cmd arc --bash $out/libexec/arcanist/support/shell/rules/bash-rules.sh
     installShellCompletion --cmd phage --bash $out/libexec/arcanist/support/shell/rules/bash-rules.sh
-    runHook postInstall
   '';
 
   doInstallCheck = true;
