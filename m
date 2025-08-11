From: "Straying" <dingdang66686@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bilibili: clean up buildInputs & nativeBuildInputs.
Date: Mon, 11 Aug 2025 10:07:41 +0000
Message-ID: <432767.patch.98ebf2c4c45a@nixpkgs.nixlore.dev>
In-Reply-To: <432767@nixpkgs.nixlore.dev>
References: <432767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432767/commits/98ebf2c4c45a6ddb50adf0cc6bfe508d7a9041eb
X-GitHub-Login: dingdang66686
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yiyu Zhou <yiyuzhou19@gmail.com>
---
 .../ky/kylin-virtual-keyboard/package.nix     | 24 +++++++++++--------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ky/kylin-virtual-keyboard/package.nix b/pkgs/by-name/ky/kylin-virtual-keyboard/package.nix
index e7f9a0225ce8..38f579a17226 100644
--- a/pkgs/by-name/ky/kylin-virtual-keyboard/package.nix
+++ b/pkgs/by-name/ky/kylin-virtual-keyboard/package.nix
@@ -28,21 +28,25 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     pkg-config
-    libsForQt5.wrapQtAppsHook
-    libsForQt5.qtgraphicaleffects
     glib
-  ];
+  ]
+  ++ (with libsForQt5; [
+    wrapQtAppsHook
+    qtgraphicaleffects
+  ]);
 
   buildInputs = [
-    libsForQt5.qtbase
-    libsForQt5.qtdeclarative
-    libsForQt5.qtquickcontrols2
-    libsForQt5.qtsvg
     fcitx5
-    libsForQt5.fcitx5-qt
-    libsForQt5.kwindowsystem
     gsettings-qt
-  ];
+  ]
+  ++ (with libsForQt5; [
+    qtbase
+    qtdeclarative
+    qtquickcontrols2
+    qtsvg
+    fcitx5-qt
+    kwindowsystem
+  ]);
 
   patchPhase = ''
     substituteInPlace CMakeLists.txt \
