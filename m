From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5-with-addons: avoid empty path segment in `LD_LIBRARY_PATH`
Date: Sat, 25 Jul 2026 12:38:31 +0000
Message-ID: <545592.patch.eb0ce37186bb@nixpkgs.nixlore.dev>
In-Reply-To: <545592@nixpkgs.nixlore.dev>
References: <545592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545592/commits/eb0ce37186bbfcf6b31a49aefa979dc8a8cfd4c9
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/fcitx5/with-addons.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/inputmethods/fcitx5/with-addons.nix b/pkgs/tools/inputmethods/fcitx5/with-addons.nix
index 2d3a2b107c92..7523f7c3b127 100644
--- a/pkgs/tools/inputmethods/fcitx5/with-addons.nix
+++ b/pkgs/tools/inputmethods/fcitx5/with-addons.nix
@@ -12,6 +12,9 @@
   addons ? [ ],
 }:
 
+let
+  extraLdLibraries = lib.flatten (map (x: x.extraLdLibraries or [ ]) addons);
+in
 symlinkJoin {
   name = "fcitx5-with-addons-${fcitx5.version}";
 
@@ -37,10 +40,11 @@ symlinkJoin {
       --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE" \
       --prefix FCITX_ADDON_DIRS : "$out/lib/fcitx5" \
       --suffix XDG_DATA_DIRS : "$out/share" \
-      --suffix PATH : "$out/bin" \
-      --suffix LD_LIBRARY_PATH : "${
-        lib.makeLibraryPath (lib.flatten (map (x: x.extraLdLibraries or [ ]) addons))
-      }"
+      --suffix PATH : "$out/bin" ${
+        lib.optionalString (
+          extraLdLibraries != [ ]
+        ) ''--suffix LD_LIBRARY_PATH : "${lib.makeLibraryPath extraLdLibraries}"''
+      }
 
     ${lib.optionalString withConfigtool ''
       # Configtool call libexec/fcitx5-qt5-gui-wrapper for gui addons in FCITX_ADDON_DIRS
