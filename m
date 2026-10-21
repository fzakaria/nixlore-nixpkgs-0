From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.sddm-unwrapped: add systemdSupport option
Date: Wed, 21 Oct 2026 01:55:02 +0000
Message-ID: <576640.patch.99b9295c1e42@nixpkgs.nixlore.dev>
In-Reply-To: <576640@nixpkgs.nixlore.dev>
References: <576640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576640/commits/99b9295c1e427dd1953729f7ed4d50ae430ef45c
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/display-managers/sddm/unwrapped.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/display-managers/sddm/unwrapped.nix b/pkgs/applications/display-managers/sddm/unwrapped.nix
index 62f882735efe..f199a33f7dc5 100644
--- a/pkgs/applications/display-managers/sddm/unwrapped.nix
+++ b/pkgs/applications/display-managers/sddm/unwrapped.nix
@@ -12,6 +12,7 @@
   qtbase,
   qtdeclarative,
   qtquickcontrols2 ? null,
+  systemdSupport ? true,
   systemdLibs,
   xkeyboard-config,
   nixosTests,
@@ -67,6 +68,8 @@ stdenv.mkDerivation (finalAttrs: {
     qtbase
     qtdeclarative
     qtquickcontrols2
+  ]
+  ++ lib.optionals systemdSupport [
     systemdLibs
   ];
 
@@ -76,6 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     (lib.cmakeBool "BUILD_WITH_QT6" isQt6)
     (lib.cmakeBool "BUILD_MAN_PAGES" true)
+    (lib.cmakeBool "NO_SYSTEMD" (!systemdSupport))
     "-DCONFIG_FILE=/etc/sddm.conf"
     "-DCONFIG_DIR=/etc/sddm.conf.d"
 
@@ -91,10 +95,12 @@ stdenv.mkDerivation (finalAttrs: {
 
     "-DQT_IMPORTS_DIR=${placeholder "out"}/${qtbase.qtQmlPrefix}"
     "-DCMAKE_INSTALL_SYSCONFDIR=${placeholder "out"}/etc"
+    "-DDBUS_CONFIG_DIR=${placeholder "out"}/share/dbus-1/system.d"
+  ]
+  ++ lib.optionals systemdSupport [
     "-DSYSTEMD_SYSTEM_UNIT_DIR=${placeholder "out"}/lib/systemd/system"
     "-DSYSTEMD_SYSUSERS_DIR=${placeholder "out"}/lib/sysusers.d"
     "-DSYSTEMD_TMPFILES_DIR=${placeholder "out"}/lib/tmpfiles.d"
-    "-DDBUS_CONFIG_DIR=${placeholder "out"}/share/dbus-1/system.d"
   ];
 
   postInstall = ''
