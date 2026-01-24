From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] telegram-desktop: fix build with structuredAttrs
Date: Sat, 24 Jan 2026 19:38:14 +0000
Message-ID: <483445.patch.e7f58bd3d425@nixpkgs.nixlore.dev>
In-Reply-To: <483445@nixpkgs.nixlore.dev>
References: <483445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483445/commits/e7f58bd3d425713ed985aa1ad80f5b016dfbbeee
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes _64gram build
---
 .../telegram/telegram-desktop/default.nix      | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
index 85597e015e99..165faf318be1 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix
@@ -51,15 +51,19 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   qtWrapperArgs = lib.optionals (stdenv.hostPlatform.isLinux && withWebkit) [
-    "--prefix"
-    "LD_LIBRARY_PATH"
-    ":"
-    (lib.makeLibraryPath [
-      geoclue2
-      webkitgtk_4_1
-    ])
+    [
+      "--prefix"
+      "LD_LIBRARY_PATH"
+      ":"
+      (lib.makeLibraryPath [
+        geoclue2
+        webkitgtk_4_1
+      ])
+    ]
   ];
 
+  __structuredAttrs = true;
+
   dontUnpack = true;
   dontWrapGApps = true;
   dontWrapQtApps = stdenv.hostPlatform.isDarwin;
