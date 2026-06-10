From: "Andrea Ciceri" <andrea.ciceri@autistici.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] amule-cmd: init at 3.0.0
Date: Wed, 10 Jun 2026 08:11:32 +0000
Message-ID: <530259.patch.25750c3f1118@nixpkgs.nixlore.dev>
In-Reply-To: <530259@nixpkgs.nixlore.dev>
References: <530259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530259/commits/25750c3f111819c08ab5c0656b03e39036fd7b96
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amule-cmd/package.nix | 13 +++++++++++++
 pkgs/by-name/am/amule/package.nix     | 12 ++++++------
 2 files changed, 19 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/am/amule-cmd/package.nix

diff --git a/pkgs/by-name/am/amule-cmd/package.nix b/pkgs/by-name/am/amule-cmd/package.nix
new file mode 100644
index 000000000000..46f02a3d16db
--- /dev/null
+++ b/pkgs/by-name/am/amule-cmd/package.nix
@@ -0,0 +1,13 @@
+{
+  amule,
+  ...
+}@args:
+
+amule.override (
+  {
+    monolithic = false;
+    textClient = true;
+    mainProgram = "amulecmd";
+  }
+  // removeAttrs args [ "amule" ]
+)
diff --git a/pkgs/by-name/am/amule/package.nix b/pkgs/by-name/am/amule/package.nix
index 3eab1c0d371d..1a50903cfa2f 100644
--- a/pkgs/by-name/am/amule/package.nix
+++ b/pkgs/by-name/am/amule/package.nix
@@ -91,7 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
     libupnp
     boost
   ]
-  # the GUI and daemon bind the Wayland app_id / X11 WM_CLASS via g_set_prgname();
+  # the GUI and daemon bind the Wayland app_id/X11 WM_CLASS via g_set_prgname();
   # libsysprof-capture satisfies glib-2.0.pc's Requires.private so the
   # pkg-config checks resolve cleanly
   ++ lib.optionals (stdenv.hostPlatform.isLinux && (monolithic || enableDaemon || client)) [
@@ -102,7 +102,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional stdenv.hostPlatform.isLinux curl
   # StatusNotifierItem tray icon; without it aMule falls back to the legacy
   # GtkStatusIcon, invisible on modern GNOME/wlroots. gtk3 brings the
-  # gtk+-3.0.pc that ayatana-appindicator3-0.1.pc requires.
+  # gtk+-3.0.pc that ayatana-appindicator3-0.1.pc requires
   ++ lib.optionals (stdenv.hostPlatform.isLinux && monolithic) [
     gtk3
     libayatana-appindicator
@@ -120,15 +120,15 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "BUILD_REMOTEGUI" client)
     (lib.cmakeBool "BUILD_AMULECMD" textClient)
     (lib.cmakeBool "BUILD_WEBSERVER" httpServer)
-    # with strictDeps FindwxWidgets cannot find wx-config in PATH; the
-    # script runs on the build machine even when wxwidgets is a host dep
+    # with strictDeps FindwxWidgets cannot find wx-config in PATH
+    # the script runs on the build machine even when wxwidgets is a host dependency
     (lib.cmakeFeature "wxWidgets_CONFIG_EXECUTABLE" (
       lib.getExe' (lib.getDev wxwidgets_3_2) "wx-config"
     ))
   ];
 
-  # On darwin the GUIs are installed as app bundles in $out; move them to
-  # $out/Applications and expose the inner binaries in $out/bin.
+  # On darwin the GUIs are installed as app bundles in $out
+  # move them to $out/Applications and expose the inner binaries in $out/bin
   postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
     for app in "$out"/*.app; do
       [ -e "$app" ] || continue
