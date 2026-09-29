From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dbus: allow disabling apparmor and libaudit
Date: Tue, 29 Sep 2026 03:40:55 +0000
Message-ID: <568103.patch.8add34a74d0b@nixpkgs.nixlore.dev>
In-Reply-To: <568103@nixpkgs.nixlore.dev>
References: <568103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568103/commits/8add34a74d0be44bc50883fd5367e5ec4d0e90c0
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c1aa59a3da309b29bf56d213026ce4630d56bf39)
---
 pkgs/by-name/db/dbus/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/db/dbus/package.nix b/pkgs/by-name/db/dbus/package.nix
index 2e1f36b7831e..bd85379665e3 100644
--- a/pkgs/by-name/db/dbus/package.nix
+++ b/pkgs/by-name/db/dbus/package.nix
@@ -21,6 +21,8 @@
   libx11,
   libsm,
   libice,
+  apparmorSupport ? stdenv.hostPlatform.isLinux,
+  libauditSupport ? stdenv.hostPlatform.isLinux,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -87,9 +89,13 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional enableSystemd systemdMinimal
   ++ lib.optionals stdenv.hostPlatform.isLinux [
-    audit
-    libapparmor
     libcap_ng
+  ]
+  ++ lib.optionals apparmorSupport [
+    libapparmor
+  ]
+  ++ lib.optionals libauditSupport [
+    audit
   ];
   # ToDo: optional selinux?
 
@@ -119,10 +125,10 @@ stdenv.mkDerivation (finalAttrs: {
     "-Dsystemd_system_unitdir=${placeholder "out"}/etc/systemd/system"
     "-Dsystemd_user_unitdir=${placeholder "out"}/etc/systemd/user"
     (lib.mesonEnable "x11_autolaunch" x11Support)
-    (lib.mesonEnable "apparmor" stdenv.hostPlatform.isLinux)
+    (lib.mesonEnable "apparmor" apparmorSupport)
     (lib.mesonEnable "epoll" stdenv.hostPlatform.isLinux)
     (lib.mesonEnable "inotify" stdenv.hostPlatform.isLinux)
-    (lib.mesonEnable "libaudit" stdenv.hostPlatform.isLinux)
+    (lib.mesonEnable "libaudit" libauditSupport)
     (lib.mesonEnable "kqueue" (stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isBSD))
     (lib.mesonEnable "launchd" stdenv.hostPlatform.isDarwin)
     (lib.mesonEnable "systemd" enableSystemd)
