From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kitty: update kitty-bin in updateScript
Date: Tue, 24 Nov 2026 07:43:16 +0000
Message-ID: <592460.patch.0e58c4adc89a@nixpkgs.nixlore.dev>
In-Reply-To: <592460@nixpkgs.nixlore.dev>
References: <592460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592460/commits/0e58c4adc89ab363c5b80083442108c734116463
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kitty/package.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ki/kitty/package.nix b/pkgs/by-name/ki/kitty/package.nix
index 3c0ded4007ab..4a4bcbce4037 100644
--- a/pkgs/by-name/ki/kitty/package.nix
+++ b/pkgs/by-name/ki/kitty/package.nix
@@ -42,7 +42,8 @@
   nixosTests,
   go_1_26,
   buildGo126Module,
-  nix-update-script,
+  nix-update,
+  writeShellApplication,
   makeBinaryWrapper,
   darwin,
   cairo,
@@ -337,7 +338,18 @@ buildPythonApplication rec {
     tests = lib.optionalAttrs stdenv.hostPlatform.isLinux {
       default = nixosTests.terminal-emulators.kitty;
     };
-    updateScript = nix-update-script { };
+    # kitty-bin is darwin-only, so nixpkgs-update cannot build it directly on x86_64-linux.
+    # Update it alongside kitty, without failing if the macOS DMG is not uploaded yet.
+    updateScript = lib.getExe (writeShellApplication {
+      name = "kitty-update";
+      runtimeInputs = [ nix-update ];
+      text = ''
+        nix-update kitty "$@"
+        if ! nix-update kitty-bin "$@"; then
+          echo "Warning: failed to update kitty-bin (is the DMG uploaded yet?)" >&2
+        fi
+      '';
+    });
   };
 
   meta = {
