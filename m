From: =?utf-8?q?Ren=C3=A9_Neumann?= <necoro@necoro.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop danbst
Date: Wed, 11 Feb 2026 16:50:22 +0000
Message-ID: <489466.patch.7d41466e445c@nixpkgs.nixlore.dev>
In-Reply-To: <489466@nixpkgs.nixlore.dev>
References: <489466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489466/commits/7d41466e445c60a1507af497a090b1319eeece8c
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                             | 6 ------
 nixos/modules/services/web-servers/tomcat.nix               | 1 -
 nixos/tests/containers-reloadable.nix                       | 2 +-
 nixos/tests/nginx.nix                                       | 1 -
 .../rxvt-unicode-plugins/urxvt-vtwheel/default.nix          | 2 +-
 pkgs/by-name/do/dolt/package.nix                            | 2 +-
 pkgs/by-name/to/tortoisehg/package.nix                      | 1 -
 pkgs/development/python-modules/iniparse/default.nix        | 2 +-
 pkgs/servers/sql/postgresql/ext/pg_repack.nix               | 2 +-
 pkgs/servers/sql/postgresql/ext/pg_similarity.nix           | 2 +-
 10 files changed, 6 insertions(+), 15 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5882858362d9..ddad26abe5b1 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5800,12 +5800,6 @@
     name = "Daniil Berendeev";
     keys = [ { fingerprint = "60D7 0EE0 3BD4 A415 B255  1938 6556 0668 006B 4906"; } ];
   };
-  danbst = {
-    email = "abcz2.uprola@gmail.com";
-    github = "danbst";
-    githubId = 743057;
-    name = "Danylo Hlynskyi";
-  };
   danbulant = {
     name = "Daniel Bulant";
     email = "danbulant@gmail.com";
diff --git a/nixos/modules/services/web-servers/tomcat.nix b/nixos/modules/services/web-servers/tomcat.nix
index db3b3ac8d90f..22d2b274d290 100644
--- a/nixos/modules/services/web-servers/tomcat.nix
+++ b/nixos/modules/services/web-servers/tomcat.nix
@@ -14,7 +14,6 @@ in
 {
   meta = {
     maintainers = with lib.maintainers; [
-      danbst
       anthonyroussel
     ];
   };
diff --git a/nixos/tests/containers-reloadable.nix b/nixos/tests/containers-reloadable.nix
index 9854db830550..3d6803143a85 100644
--- a/nixos/tests/containers-reloadable.nix
+++ b/nixos/tests/containers-reloadable.nix
@@ -2,7 +2,7 @@
 {
   name = "containers-reloadable";
   meta = {
-    maintainers = with lib.maintainers; [ danbst ];
+    maintainers = [ ];
   };
 
   nodes = {
diff --git a/nixos/tests/nginx.nix b/nixos/tests/nginx.nix
index 476824e3a9ec..821ece83c73e 100644
--- a/nixos/tests/nginx.nix
+++ b/nixos/tests/nginx.nix
@@ -10,7 +10,6 @@
   meta = with pkgs.lib.maintainers; {
     maintainers = [
       mbbx6spp
-      danbst
     ];
   };
 
diff --git a/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-vtwheel/default.nix b/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-vtwheel/default.nix
index 408d275c8a2d..5942037f861a 100644
--- a/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-vtwheel/default.nix
+++ b/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-vtwheel/default.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation {
     description = "Pass mouse wheel commands to secondary screens (screen, less, nano, etc)";
     homepage = "https://aur.archlinux.org/packages/urxvt-vtwheel";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ danbst ];
+    maintainers = [ ];
     platforms = with lib.platforms; unix;
   };
 
diff --git a/pkgs/by-name/do/dolt/package.nix b/pkgs/by-name/do/dolt/package.nix
index cd571f791097..cbfff0b01c04 100644
--- a/pkgs/by-name/do/dolt/package.nix
+++ b/pkgs/by-name/do/dolt/package.nix
@@ -26,6 +26,6 @@ buildGoModule (finalAttrs: {
     mainProgram = "dolt";
     homepage = "https://github.com/dolthub/dolt";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ danbst ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/to/tortoisehg/package.nix b/pkgs/by-name/to/tortoisehg/package.nix
index e44d4d6fdda8..23781b426af6 100644
--- a/pkgs/by-name/to/tortoisehg/package.nix
+++ b/pkgs/by-name/to/tortoisehg/package.nix
@@ -76,7 +76,6 @@ python3Packages.buildPythonApplication {
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
-      danbst
       gbtb
     ];
   };
diff --git a/pkgs/development/python-modules/iniparse/default.nix b/pkgs/development/python-modules/iniparse/default.nix
index 18d922c90e48..36efa6761449 100644
--- a/pkgs/development/python-modules/iniparse/default.nix
+++ b/pkgs/development/python-modules/iniparse/default.nix
@@ -29,6 +29,6 @@ buildPythonPackage rec {
     description = "Accessing and Modifying INI files";
     homepage = "https://github.com/candlepin/python-iniparse";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ danbst ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/servers/sql/postgresql/ext/pg_repack.nix b/pkgs/servers/sql/postgresql/ext/pg_repack.nix
index d56ef90deba4..87850a7d20a6 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_repack.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_repack.nix
@@ -45,7 +45,7 @@ postgresqlBuildExtension (finalAttrs: {
     '';
     homepage = "https://github.com/reorg/pg_repack";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ danbst ];
+    maintainers = [ ];
     inherit (postgresql.meta) platforms;
     mainProgram = "pg_repack";
   };
diff --git a/pkgs/servers/sql/postgresql/ext/pg_similarity.nix b/pkgs/servers/sql/postgresql/ext/pg_similarity.nix
index 4b2b2266e65f..6caa133c36b1 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_similarity.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_similarity.nix
@@ -38,6 +38,6 @@ postgresqlBuildExtension {
     '';
     platforms = postgresql.meta.platforms;
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ danbst ];
+    maintainers = [ ];
   };
 }
