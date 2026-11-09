From: "mirdukkkkk" <karmulav@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iloader: fix build with system aws-lc
Date: Mon, 09 Nov 2026 02:21:38 +0000
Message-ID: <585227.patch.51d22d9073b1@nixpkgs.nixlore.dev>
In-Reply-To: <585227@nixpkgs.nixlore.dev>
References: <585227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585227/commits/51d22d9073b1c37e8706f4a2581f44abfcbe96d6
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/il/iloader/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/il/iloader/package.nix b/pkgs/by-name/il/iloader/package.nix
index f435339eb579..6f7e6feb8fec 100644
--- a/pkgs/by-name/il/iloader/package.nix
+++ b/pkgs/by-name/il/iloader/package.nix
@@ -10,6 +10,7 @@
   bun,
   writableTmpDirAsHomeHook,
 
+  aws-lc,
   glib,
   glib-networking,
   gst_all_1,
@@ -93,7 +94,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isLinux [ wrapGAppsHook3 ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ makeWrapper ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+  buildInputs = [
+    aws-lc
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     gst_all_1.gstreamer
     gst_all_1.gst-plugins-base
     webkitgtk_4_1
