From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opencode-desktop: fix build
Date: Wed, 25 Mar 2026 05:12:59 +0000
Message-ID: <503261.patch.0c974c8c2323@nixpkgs.nixlore.dev>
In-Reply-To: <503261@nixpkgs.nixlore.dev>
References: <503261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503261/commits/0c974c8c232302558c5e6786fb2e694b486d5a18
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencode-desktop/package.nix | 30 +++++++++++++-------
 1 file changed, 19 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
index 01349c081c21..b79591c986de 100644
--- a/pkgs/by-name/op/opencode-desktop/package.nix
+++ b/pkgs/by-name/op/opencode-desktop/package.nix
@@ -14,6 +14,7 @@
   dbus,
   glib,
   gtk3,
+  gst_all_1,
   libsoup_3,
   librsvg,
   libappindicator-gtk3,
@@ -47,17 +48,24 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ wrapGAppsHook4 ];
 
-  buildInputs = lib.optionals stdenv.isLinux [
-    dbus
-    glib
-    gtk3
-    libsoup_3
-    librsvg
-    libappindicator-gtk3
-    glib-networking
-    openssl
-    webkitgtk_4_1
-  ];
+  buildInputs = (
+    lib.optionals stdenv.isLinux [
+      dbus
+      glib
+      gtk3
+      libsoup_3
+      librsvg
+      libappindicator-gtk3
+      glib-networking
+      openssl
+      webkitgtk_4_1
+    ]
+    ++ (with gst_all_1; [
+      gst-plugins-bad # fakevideosink
+      gst-plugins-base # appsink and autoaudiosink
+      gst-plugins-good # autoaudiosink
+    ])
+  );
 
   strictDeps = true;
 
