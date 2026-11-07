From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qmapshack: fix desktop icon
Date: Sat, 07 Nov 2026 10:22:05 +0000
Message-ID: <584369.patch.a2256e8e1491@nixpkgs.nixlore.dev>
In-Reply-To: <584369@nixpkgs.nixlore.dev>
References: <584369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584369/commits/a2256e8e149143d7111d0f046556492b020fa0fa
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch fixes `app_id` under Wayland for runtime desktop icon. Previously
`WAYLAND_DEBUG=client qmapshack |& grep app_id` would show `"org.qlandkarte."`
---
 .../qm/qmapshack/desktop-filename.patch       | 24 +++++++++++++++++++
 pkgs/by-name/qm/qmapshack/package.nix         |  6 ++++-
 2 files changed, 29 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/qm/qmapshack/desktop-filename.patch

diff --git a/pkgs/by-name/qm/qmapshack/desktop-filename.patch b/pkgs/by-name/qm/qmapshack/desktop-filename.patch
new file mode 100644
index 000000000000..4ca8463ea3e7
--- /dev/null
+++ b/pkgs/by-name/qm/qmapshack/desktop-filename.patch
@@ -0,0 +1,24 @@
+diff --git i/src/qmapshack/main.cpp w/src/qmapshack/main.cpp
+index 00cf8e69..e7a16714 100644
+--- i/src/qmapshack/main.cpp
++++ w/src/qmapshack/main.cpp
+@@ -47,6 +47,7 @@ int main(int argc, char** argv) {
+   QCoreApplication::setApplicationName("QMapShack");
+   QCoreApplication::setOrganizationName("QLandkarte");
+   QCoreApplication::setOrganizationDomain("qlandkarte.org");
++  QGuiApplication::setDesktopFileName("org.qlandkarte.qmapshack");
+   QCoreApplication::setApplicationVersion(VER_STR);
+   QCoreApplication::setAttribute(Qt::AA_DontShowIconsInMenus, false);
+   QCoreApplication::setAttribute(Qt::AA_DontShowShortcutsInContextMenus, false);
+diff --git i/src/qmaptool/main.cpp w/src/qmaptool/main.cpp
+index 7f516d3e..d481014d 100644
+--- i/src/qmaptool/main.cpp
++++ w/src/qmaptool/main.cpp
+@@ -46,6 +46,7 @@ int main(int argc, char** argv) {
+   QCoreApplication::setApplicationName("QMapTool");
+   QCoreApplication::setOrganizationName("QLandkarte");
+   QCoreApplication::setOrganizationDomain("qlandkarte.org");
++  QGuiApplication::setDesktopFileName("org.qlandkarte.qmaptool");
+   QCoreApplication::setApplicationVersion(VER_STR);
+   QCoreApplication::setAttribute(Qt::AA_DontShowIconsInMenus, false);
+   QCoreApplication::setAttribute(Qt::AA_DontShowShortcutsInContextMenus, false);
diff --git a/pkgs/by-name/qm/qmapshack/package.nix b/pkgs/by-name/qm/qmapshack/package.nix
index 5ead427849d6..f456505c32a2 100644
--- a/pkgs/by-name/qm/qmapshack/package.nix
+++ b/pkgs/by-name/qm/qmapshack/package.nix
@@ -24,7 +24,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-mayPiVV9F6yxDnRyNLrZSiDSPsIRILsaF53Qm7SISg0=";
   };
 
-  patches = [ ./dont_fetch_dependencies.patch ];
+  patches = [
+    ./dont_fetch_dependencies.patch
+    # calls `app.setDesktopFileName` - distros that don't wrap the binary apparently don't need this.
+    ./desktop-filename.patch
+  ];
 
   nativeBuildInputs = [
     cmake
