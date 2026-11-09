From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] lilv: make default_lv2_path more readable
Date: Mon, 09 Nov 2026 16:53:27 +0000
Message-ID: <585575.patch.6acf11b190ce@nixpkgs.nixlore.dev>
In-Reply-To: <585575@nixpkgs.nixlore.dev>
References: <585575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585575/commits/6acf11b190ce94e113a1d1ab58daaedcfd3df059
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lilv/package.nix | 25 +++++++++++++++++++------
 1 file changed, 19 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/lilv/package.nix b/pkgs/by-name/li/lilv/package.nix
index a1c2b4538409..a0a4cf0488b1 100644
--- a/pkgs/by-name/li/lilv/package.nix
+++ b/pkgs/by-name/li/lilv/package.nix
@@ -56,14 +56,27 @@ stdenv.mkDerivation (finalAttrs: {
   # Add nix and NixOS specific lv2 paths
   # The default values are from: https://github.com/lv2/lilv/blob/master/src/lilv_config.h
   ++ lib.optional stdenv.hostPlatform.isDarwin (
-    lib.mesonOption "default_lv2_path" "~/.lv2:~/Library/Audio/Plug-Ins/LV2:"
-    + "/usr/local/lib/lv2:/usr/lib/lv2:"
-    + "/Library/Audio/Plug-Ins/LV2:"
-    + "~/.nix-profile/lib/lv2"
+    lib.mesonOption "default_lv2_path" (
+      lib.concatStringsSep ":" [
+        "~/.lv2"
+        "~/Library/Audio/Plug-Ins/LV2"
+        "/usr/local/lib/lv2"
+        "/usr/lib/lv2"
+        "/Library/Audio/Plug-Ins/LV2"
+        "~/.nix-profile/lib/lv2"
+      ]
+    )
   )
   ++ lib.optional stdenv.hostPlatform.isLinux (
-    lib.mesonOption "default_lv2_path" "~/.lv2:/usr/local/lib/lv2:/usr/lib/lv2:"
-    + "~/.nix-profile/lib/lv2:/run/current-system/sw/lib/lv2"
+    lib.mesonOption "default_lv2_path" (
+      lib.concatStringsSep ":" [
+        "~/.lv2"
+        "/usr/local/lib/lv2"
+        "/usr/lib/lv2"
+        "~/.nix-profile/lib/lv2"
+        "/run/current-system/sw/lib/lv2"
+      ]
+    )
   );
 
   passthru = {
