From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.dbus-python: remove explicit `build-dir` setting
Date: Fri, 27 Mar 2026 13:57:34 +0000
Message-ID: <504111.patch.fb6f53128ee4@nixpkgs.nixlore.dev>
In-Reply-To: <504111@nixpkgs.nixlore.dev>
References: <504111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504111/commits/fb6f53128ee48c5ff91a7df8925a3521dd789abc
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`build-dir` is now set to `build` by default by the meson-python setup
hook.
---
 pkgs/development/python-modules/dbus-python/default.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/dbus-python/default.nix b/pkgs/development/python-modules/dbus-python/default.nix
index 0cc3713723af..ed518d645081 100644
--- a/pkgs/development/python-modules/dbus-python/default.nix
+++ b/pkgs/development/python-modules/dbus-python/default.nix
@@ -63,11 +63,6 @@ lib.fix (
       dbus-glib
     ];
 
-    pypaBuildFlags = [
-      # Don't discard meson build directory, still needed for tests!
-      "-Cbuild-dir=_meson-build"
-    ];
-
     mesonFlags = [ (lib.mesonBool "tests" finalPackage.doInstallCheck) ];
 
     # workaround bug in meson-python
@@ -87,7 +82,7 @@ lib.fix (
     checkPhase = ''
       runHook preCheck
 
-      meson test -C _meson-build --no-rebuild --print-errorlogs --timeout-multiplier 0
+      meson test -C build --no-rebuild --print-errorlogs --timeout-multiplier 0
 
       runHook postCheck
     '';
