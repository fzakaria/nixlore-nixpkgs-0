From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/39] rustdesk-flutter: make extraWrapProgramArgs a list
Date: Sun, 13 Sep 2026 16:10:43 +0000
Message-ID: <562933.patch.bdfac5838703@nixpkgs.nixlore.dev>
In-Reply-To: <562933@nixpkgs.nixlore.dev>
References: <562933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562933/commits/bdfac5838703d19338cde77a876ff4b603a9ea77
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustdesk-flutter/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ru/rustdesk-flutter/package.nix b/pkgs/by-name/ru/rustdesk-flutter/package.nix
index d1fc06b2bb1d..64ecf96d8dd2 100644
--- a/pkgs/by-name/ru/rustdesk-flutter/package.nix
+++ b/pkgs/by-name/ru/rustdesk-flutter/package.nix
@@ -219,10 +219,16 @@ flutter329.buildFlutterApplication rec {
     cp ../res/scalable.svg $out/share/icons/hicolor/scalable/apps/rustdesk.svg
   '';
 
-  extraWrapProgramArgs = ''
-    --prefix LD_LIBRARY_PATH : ${addDriverRunpath.driverLink}/lib \
-    --prefix PATH : ${lib.makeBinPath [ xdg-user-dirs ]}
-  '';
+  extraWrapProgramArgs = [
+    "--prefix"
+    "LD_LIBRARY_PATH"
+    ":"
+    "${addDriverRunpath.driverLink}/lib"
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ xdg-user-dirs ])
+  ];
 
   desktopItems = [
     (makeDesktopItem {
