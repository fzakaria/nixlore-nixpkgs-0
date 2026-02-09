From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/51] kdeltachat: move env variable(s) into env for structuredAttrs
Date: Mon, 09 Feb 2026 21:41:42 +0000
Message-ID: <488870.patch.a30b79e1aa7f@nixpkgs.nixlore.dev>
In-Reply-To: <488870@nixpkgs.nixlore.dev>
References: <488870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488870/commits/a30b79e1aa7fd5b09c6886cbba17f7ac2dd7375f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kd/kdeltachat/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/kd/kdeltachat/package.nix b/pkgs/by-name/kd/kdeltachat/package.nix
index b3935553a873..6308c12ddb0a 100644
--- a/pkgs/by-name/kd/kdeltachat/package.nix
+++ b/pkgs/by-name/kd/kdeltachat/package.nix
@@ -61,12 +61,14 @@ stdenv.mkDerivation {
     qtwebengine
   ];
 
-  # needed for qmlplugindump to work
-  QT_PLUGIN_PATH = "${qtbase.bin}/${qtbase.qtPluginPrefix}";
-  QML2_IMPORT_PATH = lib.concatMapStringsSep ":" (lib: "${lib}/${qtbase.qtQmlPrefix}") [
-    kirigami2
-    qtmultimedia
-  ];
+  env = {
+    # needed for qmlplugindump to work
+    QT_PLUGIN_PATH = "${qtbase.bin}/${qtbase.qtPluginPrefix}";
+    QML2_IMPORT_PATH = lib.concatMapStringsSep ":" (lib: "${lib}/${qtbase.qtQmlPrefix}") [
+      kirigami2
+      qtmultimedia
+    ];
+  };
 
   meta = {
     description = "Delta Chat client using Kirigami framework";
