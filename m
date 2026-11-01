From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] qt6.qtbase: build with systemdLibs
Date: Sun, 01 Nov 2026 13:15:08 +0000
Message-ID: <581752.patch.c159667d3d39@nixpkgs.nixlore.dev>
In-Reply-To: <581752@nixpkgs.nixlore.dev>
References: <581752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581752/commits/c159667d3d3901fb5dc055b61ddacc9301c4b20a
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/modules/qtbase/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
index 99c435cd0943..ac8085926432 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
@@ -21,7 +21,7 @@
   zstd,
   double-conversion,
   util-linux,
-  systemd,
+  systemdLibs,
   systemdSupport ? stdenv.hostPlatform.isLinux,
   libb2,
   md4c,
@@ -135,7 +135,7 @@ stdenv.mkDerivation {
     unixodbcDrivers.mariadb
   ]
   ++ lib.optionals systemdSupport [
-    systemd
+    systemdLibs
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     util-linux
