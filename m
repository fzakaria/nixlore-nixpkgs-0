From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] herdr: fix build in Darwin sandbox
Date: Tue, 22 Sep 2026 14:57:43 +0000
Message-ID: <565882.patch.46b9b90f42cb@nixpkgs.nixlore.dev>
In-Reply-To: <565882@nixpkgs.nixlore.dev>
References: <565882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565882/commits/46b9b90f42cb96d3386a791bd316ec91f0889987
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These paths are not accessible, just let them resolve from PATH instead.
---
 pkgs/by-name/he/herdr/package.nix | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/he/herdr/package.nix b/pkgs/by-name/he/herdr/package.nix
index 3b1b43fa4771..b94140bb115e 100644
--- a/pkgs/by-name/he/herdr/package.nix
+++ b/pkgs/by-name/he/herdr/package.nix
@@ -43,11 +43,23 @@ rustPlatform.buildRustPackage (finalAttrs: {
     xcbuild
   ];
 
-  postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
-    substituteInPlace vendor/libghostty-vt/src/build/GhosttyLibVt.zig \
-      --replace-fail 'lib.bundle_compiler_rt = true;' 'lib.bundle_compiler_rt = false;' \
-      --replace-fail 'lib.bundle_ubsan_rt = true;' 'lib.bundle_ubsan_rt = false;'
-  '';
+  postPatch =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      substituteInPlace vendor/libghostty-vt/src/build/GhosttyLibVt.zig \
+        --replace-fail 'lib.bundle_compiler_rt = true;' 'lib.bundle_compiler_rt = false;' \
+        --replace-fail 'lib.bundle_ubsan_rt = true;' 'lib.bundle_ubsan_rt = false;'
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      substituteInPlace vendor/libghostty-vt/pkg/apple-sdk/native_link.zig \
+        --replace-fail '"/usr/bin/xcrun"' '"xcrun"'
+
+      substituteInPlace vendor/libghostty-vt/src/build/GhosttyLibVt.zig \
+        --replace-fail '"/bin/ln"' '"ln"'
+
+      substituteInPlace vendor/libghostty-vt/src/build/LibtoolStep.zig \
+        --replace-fail '/bin/cp ' 'cp ' \
+        --replace-fail '/usr/bin/ranlib ' 'ranlib '
+    '';
 
   # Upstream binary tests are renamed, added, or changed between releases and
   # depend on host process details, so Nix-only patches for them are brittle.
