From: "Maxim Cournoyer" <maxim@guixotic.coop>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] makemkv: fix icon in gnome dash
Date: Mon, 06 Apr 2026 12:08:40 +0000
Message-ID: <507248.patch.32d8cd0defca@nixpkgs.nixlore.dev>
In-Reply-To: <507248@nixpkgs.nixlore.dev>
References: <507248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507248/commits/32d8cd0defca0a3a361348a4bef88f4f263ae0b8
X-GitHub-Login: apteryks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: #481571
---
 pkgs/by-name/ma/makemkv/fix-app-id.patch | 14 ++++++++++++++
 pkgs/by-name/ma/makemkv/package.nix      |  5 ++++-
 2 files changed, 18 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ma/makemkv/fix-app-id.patch

diff --git a/pkgs/by-name/ma/makemkv/fix-app-id.patch b/pkgs/by-name/ma/makemkv/fix-app-id.patch
new file mode 100644
index 000000000000..b314fd7e5b6e
--- /dev/null
+++ b/pkgs/by-name/ma/makemkv/fix-app-id.patch
@@ -0,0 +1,14 @@
+diff --git a/makemkvgui/src/main.cpp b/makemkvgui/src/main.cpp
+index 73ce457..71f822c 100644
+--- a/makemkvgui/src/main.cpp
++++ b/makemkvgui/src/main.cpp
+@@ -65,6 +65,9 @@ int qMain(int argc, char **argv)
+ #if (QT_VERSION > 0x050000)
+     QCoreApplication::setAttribute(Qt::AA_UseHighDpiPixmaps);
+ #endif
++    // Ensure the app-id ('makemkv') is set, so that GNOME can show
++    // the correct icon in the dash.
++    QGuiApplication::setDesktopFileName("makemkv");
+ 
+     CApClient::ITransport*  p_trans = NULL;
+ 
diff --git a/pkgs/by-name/ma/makemkv/package.nix b/pkgs/by-name/ma/makemkv/package.nix
index 6d4ffd64d016..de1af90e9bad 100644
--- a/pkgs/by-name/ma/makemkv/package.nix
+++ b/pkgs/by-name/ma/makemkv/package.nix
@@ -43,7 +43,10 @@ stdenv.mkDerivation (
 
     srcs = lib.attrValues finalAttrs.passthru.srcs;
     sourceRoot = "makemkv-oss-${version}";
-    patches = [ ./r13y.patch ];
+    patches = [
+      ./r13y.patch
+      ./fix-app-id.patch
+    ];
 
     enableParallelBuilding = true;
     nativeBuildInputs = [
