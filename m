From: "Bastian Kupka" <bastian.kupka@my-itbk.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloud-client: fix build with Qt 6.12
Date: Tue, 08 Dec 2026 12:25:55 +0000
Message-ID: <599219.patch.d3034c9e5b6c@nixpkgs.nixlore.dev>
In-Reply-To: <599219@nixpkgs.nixlore.dev>
References: <599219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599219/commits/d3034c9e5b6c08e4b6f5f99ccda448541a116c5e
X-GitHub-Login: bk-debug
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Include QFileInfo explicitly in asyncimageresponse.cpp.

Qt 6.12 no longer provides the complete QFileInfo
definition through the existing transitive includes.
See: https://github.com/nextcloud/desktop/pull/11432
---
 .../0002-Fix-missing-QFileInfo-include.patch         | 12 ++++++++++++
 pkgs/by-name/ne/nextcloud-client/package.nix         |  1 +
 2 files changed, 13 insertions(+)
 create mode 100644 pkgs/by-name/ne/nextcloud-client/0002-Fix-missing-QFileInfo-include.patch

diff --git a/pkgs/by-name/ne/nextcloud-client/0002-Fix-missing-QFileInfo-include.patch b/pkgs/by-name/ne/nextcloud-client/0002-Fix-missing-QFileInfo-include.patch
new file mode 100644
index 000000000000..ee7d11a6ae20
--- /dev/null
+++ b/pkgs/by-name/ne/nextcloud-client/0002-Fix-missing-QFileInfo-include.patch
@@ -0,0 +1,12 @@
+diff --git a/src/gui/tray/asyncimageresponse.cpp b/src/gui/tray/asyncimageresponse.cpp
+index 53b9990609..27211bb56d 100644
+--- a/src/gui/tray/asyncimageresponse.cpp
++++ b/src/gui/tray/asyncimageresponse.cpp
+@@ -6,6 +6,7 @@
+ #include "asyncimageresponse.h"
+ #include "trayimageutils.h"
+ 
++#include <QFileInfo>
+ #include <QIcon>
+ #include <QMimeDatabase>
+ #include <QPainter>
diff --git a/pkgs/by-name/ne/nextcloud-client/package.nix b/pkgs/by-name/ne/nextcloud-client/package.nix
index 454f501d2b29..4f8a4af0a4ab 100644
--- a/pkgs/by-name/ne/nextcloud-client/package.nix
+++ b/pkgs/by-name/ne/nextcloud-client/package.nix
@@ -43,6 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./0001-When-creating-the-autostart-entry-do-not-use-an-abso.patch
+    ./0002-Fix-missing-QFileInfo-include.patch # https://github.com/nextcloud/desktop/pull/11432
   ];
 
   postPatch = ''
