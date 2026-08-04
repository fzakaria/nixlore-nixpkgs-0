From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jetty: migrate to pkgs/by-name
Date: Tue, 04 Aug 2026 11:07:16 +0000
Message-ID: <549103.patch.c106c5982e03@nixpkgs.nixlore.dev>
In-Reply-To: <549103@nixpkgs.nixlore.dev>
References: <549103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549103/commits/c106c5982e03838993d0ef961bb8ce082d5bc776
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anthony Roussel <anthony@roussel.dev>
---
 pkgs/by-name/je/jetty/default.nix   | 58 +++++++++++++++++++++++++++++
 pkgs/by-name/je/jetty/package.nix   |  5 +++
 pkgs/servers/http/jetty/default.nix | 58 -----------------------------
 pkgs/top-level/all-packages.nix     |  4 +-
 4 files changed, 64 insertions(+), 61 deletions(-)
 create mode 100644 pkgs/by-name/je/jetty/default.nix
 create mode 100644 pkgs/by-name/je/jetty/package.nix
 delete mode 100644 pkgs/servers/http/jetty/default.nix

diff --git a/pkgs/by-name/je/jetty/default.nix b/pkgs/by-name/je/jetty/default.nix
new file mode 100644
index 000000000000..48a787cf0c62
--- /dev/null
+++ b/pkgs/by-name/je/jetty/default.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  gitUpdater,
+}:
+
+let
+  generic =
+    { version, hash }:
+    stdenvNoCC.mkDerivation rec {
+      pname = "jetty";
+
+      inherit version;
+
+      src = fetchurl {
+        url = "mirror://maven/org/eclipse/jetty/jetty-home/${version}/jetty-home-${version}.tar.gz";
+        inherit hash;
+      };
+
+      dontBuild = true;
+
+      installPhase = ''
+        mkdir -p $out
+        mv etc lib modules start.jar $out
+      '';
+
+      passthru.updateScript = gitUpdater {
+        url = "https://github.com/jetty/jetty.project.git";
+        allowedVersions = "^${lib.versions.major version}\\.";
+        ignoredVersions = "(alpha|beta).*";
+        rev-prefix = "jetty-";
+      };
+
+      meta = {
+        changelog = "https://github.com/jetty/jetty.project/releases/tag/jetty-${version}";
+        description = "Web server and javax.servlet container";
+        homepage = "https://jetty.org/";
+        platforms = lib.platforms.all;
+        sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+        license = with lib.licenses; [
+          asl20
+          epl10
+        ];
+        maintainers = with lib.maintainers; [
+          emmanuelrosa
+          anthonyroussel
+        ];
+      };
+    };
+
+in
+{
+  jetty_12 = generic {
+    version = "12.1.11";
+    hash = "sha256-fkXPjyO6xFZ/r5RiSzrEPgrrSSXLklQJ52BAmQocvpw=";
+  };
+}
diff --git a/pkgs/by-name/je/jetty/package.nix b/pkgs/by-name/je/jetty/package.nix
new file mode 100644
index 000000000000..10d453b24373
--- /dev/null
+++ b/pkgs/by-name/je/jetty/package.nix
@@ -0,0 +1,5 @@
+{
+  jetty_12,
+}:
+
+jetty_12
diff --git a/pkgs/servers/http/jetty/default.nix b/pkgs/servers/http/jetty/default.nix
deleted file mode 100644
index d2222f1380cc..000000000000
--- a/pkgs/servers/http/jetty/default.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchurl,
-  gitUpdater,
-}:
-
-let
-  common =
-    { version, hash }:
-    stdenvNoCC.mkDerivation rec {
-      pname = "jetty";
-
-      inherit version;
-
-      src = fetchurl {
-        url = "mirror://maven/org/eclipse/jetty/jetty-home/${version}/jetty-home-${version}.tar.gz";
-        inherit hash;
-      };
-
-      dontBuild = true;
-
-      installPhase = ''
-        mkdir -p $out
-        mv etc lib modules start.jar $out
-      '';
-
-      passthru.updateScript = gitUpdater {
-        url = "https://github.com/jetty/jetty.project.git";
-        allowedVersions = "^${lib.versions.major version}\\.";
-        ignoredVersions = "(alpha|beta).*";
-        rev-prefix = "jetty-";
-      };
-
-      meta = {
-        changelog = "https://github.com/jetty/jetty.project/releases/tag/jetty-${version}";
-        description = "Web server and javax.servlet container";
-        homepage = "https://jetty.org/";
-        platforms = lib.platforms.all;
-        sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-        license = with lib.licenses; [
-          asl20
-          epl10
-        ];
-        maintainers = with lib.maintainers; [
-          emmanuelrosa
-          anthonyroussel
-        ];
-      };
-    };
-
-in
-{
-  jetty_12 = common {
-    version = "12.1.11";
-    hash = "sha256-fkXPjyO6xFZ/r5RiSzrEPgrrSSXLklQJ52BAmQocvpw=";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8c6cceeaf300..a27f5cbf5700 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7360,12 +7360,10 @@ with pkgs;
 
   inspircdMinimal = inspircd.override { extraModules = [ ]; };
 
-  inherit (callPackages ../servers/http/jetty { })
+  inherit (callPackages ../by-name/je/jetty { })
     jetty_12
     ;
 
-  jetty = jetty_12;
-
   inherit
     ({
       kanidm_1_8 = callPackage ../servers/kanidm/1_8.nix {
