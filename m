From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] at-spi2-core: Find `dbus-daemon` and `dbus-broker-launch` on `PATH`
Date: Thu, 06 Aug 2026 12:54:14 +0000
Message-ID: <549867.patch.21a2601472fc@nixpkgs.nixlore.dev>
In-Reply-To: <549867@nixpkgs.nixlore.dev>
References: <549867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549867/commits/21a2601472fc62edfea2a377d7163a1bdf5ba5c6
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed to allow using `at-spi-bus-launcher` in Nix build sandbox
where the `/run/current-system` does not exist (e.g. for testing Orca).
As a side benefit, we will be able to run `at-spi-bus-launcher` on non-NixOS systems.

Also, the comment introduced in f6260a3fe5b2844671eb5dc3ff9f010009c116d1
is slightly misleading. There is no fallback – `at-spi-bus-launcher` will always launch
a new `dbus-daemon` instance (accessibility bus) to avoid clobbering the session bus.
So I adjusted the text.

Since `at-spi-dbus-bus.service` is a systemd user service, it will use `PATH`
from user profile, which might prioritize e.g. `~/.local/bin`. This could, in theory,
allow an injection of a malicious D-Bus daemon wrapper that would exfiltrate
the accessibility bus traffic. But attacker could just as well override
`at-spi-dbus-bus.service` so this should not affect security properties.
But just to reduce the chance of user profile interference, I am prepending
system directories to PATH in the launcher wrapper.
---
 pkgs/by-name/at/at-spi2-core/package.nix | 24 +++++++++++++++---------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/at/at-spi2-core/package.nix b/pkgs/by-name/at/at-spi2-core/package.nix
index 3f76500bed87..1094d8f7da80 100644
--- a/pkgs/by-name/at/at-spi2-core/package.nix
+++ b/pkgs/by-name/at/at-spi2-core/package.nix
@@ -79,15 +79,14 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = false;
 
   mesonFlags = [
-    # Provide dbus-daemon fallback when it is not already running when
-    # at-spi2-bus-launcher is executed. This allows us to avoid
-    # including the entire dbus closure in libraries linked with
-    # the at-spi2-core libraries.
-    "-Ddbus_daemon=/run/current-system/sw/bin/dbus-daemon"
+    # Allows at-spi2-bus-launcher to use dbus-daemon from PATH.
+    # This allows us to avoid including the entire dbus closure in libraries
+    # linked with the at-spi2-core libraries.
+    "-Ddbus_daemon=dbus-daemon"
   ]
   ++ lib.optionals systemdSupport [
     # Same as the above, but for dbus-broker
-    "-Ddbus_broker=/run/current-system/sw/bin/dbus-broker-launch"
+    "-Ddbus_broker=dbus-broker-launch"
   ]
   ++ lib.optionals (!systemdSupport) [
     "-Duse_systemd=false"
@@ -108,10 +107,17 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   postFixup = ''
-    # Cannot use wrapGAppsHook'due to a dependency cycle
-    wrapProgram $out/libexec/at-spi-bus-launcher \
-      ${lib.optionalString withDconf ''--prefix GIO_EXTRA_MODULES : "${lib.getLib dconf}/lib/gio/modules"''} \
+    busLauncherWrapperArgs=(
+      # Prefer dbus-daemon and dbus-broker-launch from system locations.
+      --prefix PATH : "/run/current-system/sw/bin:/usr/bin"
+
+      # Access to accessibility settings.
+      ${lib.optionalString withDconf ''--prefix GIO_EXTRA_MODULES : "${lib.getLib dconf}/lib/gio/modules"''}
       --prefix XDG_DATA_DIRS : ${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}
+    )
+
+    # Cannot use wrapGAppsHook'due to a dependency cycle
+    wrapProgram "$out/libexec/at-spi-bus-launcher" "''${busLauncherWrapperArgs[@]}"
   '';
 
   meta = {
