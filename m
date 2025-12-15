From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/47] vdr: don't use wide `with` for meta
Date: Mon, 15 Dec 2025 09:52:05 +0000
Message-ID: <470977.patch.375419f94cc8@nixpkgs.nixlore.dev>
In-Reply-To: <470977@nixpkgs.nixlore.dev>
References: <470977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470977/commits/375419f94cc8dc5df6f740d2fa00517a3d48f562
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/vdr/wrapper.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/vdr/wrapper.nix b/pkgs/applications/video/vdr/wrapper.nix
index 9680d4ad3c2e..7c57fc5098f3 100644
--- a/pkgs/applications/video/vdr/wrapper.nix
+++ b/pkgs/applications/video/vdr/wrapper.nix
@@ -26,9 +26,12 @@ symlinkJoin {
       --prefix XINE_PLUGIN_PATH ":" ${lib.escapeShellArg (makeXinePluginPath requiredXinePlugins)}
   '';
 
-  meta = with vdr.meta; {
-    inherit license homepage;
+  meta = {
+    inherit (vdr.meta) license homepage;
     description =
-      description + " (with plugins: " + lib.concatStringsSep ", " (map (x: "" + x.name) plugins) + ")";
+      vdr.meta.description
+      + " (with plugins: "
+      + lib.concatStringsSep ", " (map (x: "" + x.name) plugins)
+      + ")";
   };
 }
