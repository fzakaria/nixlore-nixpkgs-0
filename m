From: "Ev357" <evest.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5: fix svg loading
Date: Sat, 26 Jul 2025 20:44:07 +0000
Message-ID: <428697.patch.ddc6508e611f@nixpkgs.nixlore.dev>
In-Reply-To: <428697@nixpkgs.nixlore.dev>
References: <428697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428697/commits/ddc6508e611f16d12c4d89d4a8ceb777fa6cdf77
X-GitHub-Login: Ev357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fcitx5 doesn't load svg's with highlight images
---
 pkgs/tools/inputmethods/fcitx5/with-addons.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/inputmethods/fcitx5/with-addons.nix b/pkgs/tools/inputmethods/fcitx5/with-addons.nix
index b8063ec9e452..2d3a2b107c92 100644
--- a/pkgs/tools/inputmethods/fcitx5/with-addons.nix
+++ b/pkgs/tools/inputmethods/fcitx5/with-addons.nix
@@ -8,6 +8,7 @@
   libsForQt5,
   qt6Packages,
   fcitx5-gtk,
+  librsvg,
   addons ? [ ],
 }:
 
@@ -25,10 +26,15 @@ symlinkJoin {
   ]
   ++ addons;
 
+  buildInputs = [
+    librsvg
+  ];
+
   nativeBuildInputs = [ makeBinaryWrapper ];
 
   postBuild = ''
     wrapProgram $out/bin/fcitx5 \
+      --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE" \
       --prefix FCITX_ADDON_DIRS : "$out/lib/fcitx5" \
       --suffix XDG_DATA_DIRS : "$out/share" \
       --suffix PATH : "$out/bin" \
