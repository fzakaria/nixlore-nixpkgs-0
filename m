From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] rtkit: refactor mesonFlags
Date: Sun, 14 Dec 2025 06:13:44 +0000
Message-ID: <470633.patch.00a0f7b73955@nixpkgs.nixlore.dev>
In-Reply-To: <470633@nixpkgs.nixlore.dev>
References: <470633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470633/commits/00a0f7b73955bc6e1603748433efe06b90a42e48
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rtkit/package.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/rt/rtkit/package.nix b/pkgs/by-name/rt/rtkit/package.nix
index 7d68afddccfd..4d3b47ce87d8 100644
--- a/pkgs/by-name/rt/rtkit/package.nix
+++ b/pkgs/by-name/rt/rtkit/package.nix
@@ -49,13 +49,12 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   mesonFlags = [
-    "-Dinstalled_tests=false"
-
-    "-Ddbus_systemservicedir=${placeholder "out"}/share/dbus-1/system-services"
-    "-Ddbus_interfacedir=${placeholder "out"}/share/dbus-1/interfaces"
-    "-Ddbus_rulesdir=${placeholder "out"}/etc/dbus-1/system.d"
-    "-Dpolkit_actiondir=${placeholder "out"}/share/polkit-1/actions"
-    "-Dsystemd_systemunitdir=${placeholder "out"}/etc/systemd/system"
+    (lib.mesonBool "installed_tests" false)
+    (lib.mesonOption "dbus_systemservicedir" "${placeholder "out"}/share/dbus-1/system-services")
+    (lib.mesonOption "dbus_interfacedir" "${placeholder "out"}/share/dbus-1/interfaces")
+    (lib.mesonOption "dbus_rulesdir" "${placeholder "out"}/etc/dbus-1/system.d")
+    (lib.mesonOption "polkit_actiondir" "${placeholder "out"}/share/polkit-1/actions")
+    (lib.mesonOption "systemd_systemunitdir" "${placeholder "out"}/etc/systemd/system")
     (lib.mesonOption "systemd_sysusersdir" "${placeholder "out"}/lib/sysusers.d")
   ];
 
