From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5-with-addons: fix svg theme display
Date: Mon, 24 Nov 2025 11:24:49 +0000
Message-ID: <464542.patch.56c6e024d667@nixpkgs.nixlore.dev>
In-Reply-To: <464542@nixpkgs.nixlore.dev>
References: <464542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464542/commits/56c6e024d6671f7c18b17a45d2ed01390d4235bb
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/fcitx5/with-addons.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/inputmethods/fcitx5/with-addons.nix b/pkgs/tools/inputmethods/fcitx5/with-addons.nix
index b8063ec9e452..869ed2ca9618 100644
--- a/pkgs/tools/inputmethods/fcitx5/with-addons.nix
+++ b/pkgs/tools/inputmethods/fcitx5/with-addons.nix
@@ -8,6 +8,8 @@
   libsForQt5,
   qt6Packages,
   fcitx5-gtk,
+  librsvg,
+  gdk-pixbuf,
   addons ? [ ],
 }:
 
@@ -25,10 +27,16 @@ symlinkJoin {
   ]
   ++ addons;
 
-  nativeBuildInputs = [ makeBinaryWrapper ];
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    gdk-pixbuf
+  ];
 
   postBuild = ''
+    findGdkPixbufLoaders "${librsvg}"
+
     wrapProgram $out/bin/fcitx5 \
+      --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE" \
       --prefix FCITX_ADDON_DIRS : "$out/lib/fcitx5" \
       --suffix XDG_DATA_DIRS : "$out/share" \
       --suffix PATH : "$out/bin" \
