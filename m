From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/19] telegram-desktop: make kimageformats linux-only dependency
Date: Tue, 12 Aug 2025 19:38:14 +0000
Message-ID: <433177.patch.1b2784428395@nixpkgs.nixlore.dev>
In-Reply-To: <433177@nixpkgs.nixlore.dev>
References: <433177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433177/commits/1b27844283958b79183cfca08eb9fd7e597f2a61
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1b77e556ff46cdc72dd47f18aa8eb345a17888c4)
---
 .../telegram/telegram-desktop/default.nix              | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
index 0b5f1d3a96d7..96b84b979a89 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
@@ -9,6 +9,9 @@
   qtsvg,
   qtwayland,
   kimageformats,
+  libavif,
+  libheif,
+  libjxl,
   wrapGAppsHook3,
   wrapQtAppsHook,
   glib-networking,
@@ -32,11 +35,16 @@ stdenv.mkDerivation (finalAttrs: {
     qtbase
     qtimageformats
     qtsvg
-    kimageformats
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
+    kimageformats
     qtwayland
   ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    libavif
+    libheif
+    libjxl
+  ]
   ++ lib.optionals withWebkit [
     glib-networking
   ];
