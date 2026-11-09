From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] prusa-slicer: generate darwin app bundle
Date: Mon, 09 Nov 2026 14:42:05 +0000
Message-ID: <585506.patch.2b4ba0e59fb1@nixpkgs.nixlore.dev>
In-Reply-To: <585506@nixpkgs.nixlore.dev>
References: <585506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585506/commits/2b4ba0e59fb1bdea1acae1fdd9f930eed5faad17
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prusa-slicer/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prusa-slicer/package.nix b/pkgs/by-name/pr/prusa-slicer/package.nix
index 10af44f60567..0ee4a3227003 100644
--- a/pkgs/by-name/pr/prusa-slicer/package.nix
+++ b/pkgs/by-name/pr/prusa-slicer/package.nix
@@ -253,6 +253,15 @@ clangStdenv.mkDerivation (finalAttrs: {
     + lib.optionalString clangStdenv.hostPlatform.isDarwin ''
       # remove unused files
       rm $out/bin/*.a
+
+      # generate app bundle
+      local bundleContents=$out/Applications/PrusaSlicer.app/Contents
+      install -Dm444 src/Info.plist -t $bundleContents
+      mkdir $bundleContents/{MacOS,Resources}
+      ln -s $out/bin/PrusaSlicer $bundleContents/MacOS/PrusaSlicer
+      for icon in $out/share/PrusaSlicer/icons/*.icns; do
+        ln -s $icon $bundleContents/Resources/
+      done
     '';
 
   preFixup = lib.optionalString clangStdenv.hostPlatform.isLinux ''
@@ -286,9 +295,7 @@ clangStdenv.mkDerivation (finalAttrs: {
       tmarkus
       fliegendewurst
     ];
+    mainDarwinApp = "mainDarwinApp.app";
     platforms = lib.platforms.unix;
-  }
-  // lib.optionalAttrs (clangStdenv.hostPlatform.isDarwin) {
-    mainProgram = "PrusaSlicer";
   };
 })
