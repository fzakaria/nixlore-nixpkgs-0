From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lxqt.lxqt-about: fix missing LXQt logo
Date: Fri, 23 Oct 2026 12:57:44 +0000
Message-ID: <577846.patch.5c36c2239c77@nixpkgs.nixlore.dev>
In-Reply-To: <577846@nixpkgs.nixlore.dev>
References: <577846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577846/commits/5c36c2239c772488fe8eb9469d3758a65adcd3d3
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LXQT_SHARE_DIR points to lxqt-about's own output directory,
but the logo is installed by lxqt-themes in a separate
Nix store path.

Reference the logo directly from lxqt-themes instead of
assuming it is installed under LXQT_SHARE_DIR.

Fixes #577540
---
 pkgs/desktops/lxqt/lxqt-about/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/desktops/lxqt/lxqt-about/default.nix b/pkgs/desktops/lxqt/lxqt-about/default.nix
index dd66a85c1372..8342c3f8a3a3 100644
--- a/pkgs/desktops/lxqt/lxqt-about/default.nix
+++ b/pkgs/desktops/lxqt/lxqt-about/default.nix
@@ -7,6 +7,7 @@
   liblxqt,
   libqtxdg,
   lxqt-build-tools,
+  lxqt-themes,
   qtsvg,
   qttools,
   qtwayland,
@@ -40,6 +41,13 @@ stdenv.mkDerivation rec {
     qtwayland
   ];
 
+  # The logo is supplied by lxqt-themes
+  postPatch = ''
+    substituteInPlace aboutdialog/lxqtaboutdialog.cpp \
+      --replace-fail 'QStringLiteral(LXQT_SHARE_DIR) + QStringLiteral("/graphics/lxqt_logo.png")' \
+                     'QStringLiteral("${lxqt-themes}/share/lxqt/graphics/lxqt_logo.png")'
+  '';
+
   passthru.updateScript = gitUpdater { };
 
   meta = {
