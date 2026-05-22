From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gnome-remote-desktop: prevent systemd service file modifications
Date: Fri, 22 May 2026 19:17:07 +0000
Message-ID: <523122.patch.340cae999982@nixpkgs.nixlore.dev>
In-Reply-To: <523122@nixpkgs.nixlore.dev>
References: <523122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523122/commits/340cae999982de6b1092120f0dacb276dc9670e5
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-pkexec-path.patch                    | 26 ++++++++
 .../0002-immutable-systemd.patch              | 62 +++++++++++++++++++
 .../gn/gnome-remote-desktop/package.nix       |  5 ++
 3 files changed, 93 insertions(+)
 create mode 100644 pkgs/by-name/gn/gnome-remote-desktop/0001-pkexec-path.patch
 create mode 100644 pkgs/by-name/gn/gnome-remote-desktop/0002-immutable-systemd.patch

diff --git a/pkgs/by-name/gn/gnome-remote-desktop/0001-pkexec-path.patch b/pkgs/by-name/gn/gnome-remote-desktop/0001-pkexec-path.patch
new file mode 100644
index 000000000000..b042de077b23
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-remote-desktop/0001-pkexec-path.patch
@@ -0,0 +1,26 @@
+diff --git a/src/grd-ctl.c b/src/grd-ctl.c
+index 8bb1697..6d2c042 100644
+--- a/src/grd-ctl.c
++++ b/src/grd-ctl.c
+@@ -1115,7 +1115,7 @@ main (int   argc,
+
+       builder = g_strv_builder_new ();
+
+-      g_strv_builder_add (builder, "pkexec");
++      g_strv_builder_add (builder, "/run/wrappers/bin/pkexec");
+       g_strv_builder_add (builder, "--user");
+       g_strv_builder_add (builder, GRD_USERNAME);
+       g_strv_builder_add (builder, argv[0]);
+diff --git a/src/grd-utils.c b/src/grd-utils.c
+index e082fcf..2fb2faa 100644
+--- a/src/grd-utils.c
++++ b/src/grd-utils.c
+@@ -363,7 +363,7 @@ grd_toggle_systemd_unit (GrdRuntimeMode   runtime_mode,
+   builder = g_strv_builder_new ();
+
+   if (runtime_mode == GRD_RUNTIME_MODE_SYSTEM)
+-    g_strv_builder_add (builder, "pkexec");
++    g_strv_builder_add (builder, "/run/wrappers/bin/pkexec");
+
+   g_strv_builder_add (builder,
+                       GRD_LIBEXEC_DIR "/gnome-remote-desktop-enable-service");
diff --git a/pkgs/by-name/gn/gnome-remote-desktop/0002-immutable-systemd.patch b/pkgs/by-name/gn/gnome-remote-desktop/0002-immutable-systemd.patch
new file mode 100644
index 000000000000..ee2f4acba659
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-remote-desktop/0002-immutable-systemd.patch
@@ -0,0 +1,62 @@
+diff --git a/src/grd-configuration.c b/src/grd-configuration.c
+index d48b40c..aac8aed 100644
+--- a/src/grd-configuration.c
++++ b/src/grd-configuration.c
+@@ -191,6 +191,7 @@ on_handle_enable (GrdDBusRemoteDesktopConfigurationRdpServer *configuration_rdp_
+ {
+   g_autoptr (GError) error = NULL;
+
++#if 0 // skip the attempt to modify `/etc/systemd/system` when running on NixOS
+   if (!grd_toggle_systemd_unit (GRD_RUNTIME_MODE_SYSTEM, TRUE, &error))
+     {
+       g_dbus_method_invocation_return_error (invocation, G_DBUS_ERROR,
+@@ -200,6 +201,7 @@ on_handle_enable (GrdDBusRemoteDesktopConfigurationRdpServer *configuration_rdp_
+                                              error->message);
+       return G_DBUS_METHOD_INVOCATION_HANDLED;
+     }
++#endif
+
+   g_object_set (G_OBJECT (configuration->settings), "rdp-enabled", TRUE, NULL);
+
+@@ -217,6 +219,7 @@ on_handle_disable (GrdDBusRemoteDesktopConfigurationRdpServer *configuration_rdp
+ {
+   g_autoptr (GError) error = NULL;
+
++#if 0 // skip the attempt to modify `/etc/systemd/system` when running on NixOS
+   if (!grd_toggle_systemd_unit (GRD_RUNTIME_MODE_SYSTEM, FALSE, &error))
+     {
+       g_dbus_method_invocation_return_error (invocation, G_DBUS_ERROR,
+@@ -226,6 +229,7 @@ on_handle_disable (GrdDBusRemoteDesktopConfigurationRdpServer *configuration_rdp
+                                              error->message);
+       return G_DBUS_METHOD_INVOCATION_HANDLED;
+     }
++#endif
+
+   g_object_set (G_OBJECT (configuration->settings), "rdp-enabled", FALSE, NULL);
+
+diff --git a/src/grd-enable-service.c b/src/grd-enable-service.c
+index 5c98c71..bca8169 100644
+--- a/src/grd-enable-service.c
++++ b/src/grd-enable-service.c
+@@ -111,6 +111,10 @@ enable_systemd_unit (GrdRuntimeMode   runtime_mode,
+   GBusType bus_type;
+   const char *unit;
+
++  // skip the attempt to modify `/etc/systemd/system` when running on NixOS
++  if (runtime_mode == GRD_RUNTIME_MODE_SYSTEM)
++    return TRUE;
++
+   get_systemd_unit_info (runtime_mode, &bus_type, &unit);
+
+   connection = g_bus_get_sync (bus_type, NULL, error);
+@@ -157,6 +161,10 @@ disable_systemd_unit (GrdRuntimeMode   runtime_mode,
+   GBusType bus_type;
+   const char *unit;
+
++  // skip the attempt to modify `/etc/systemd/system` when running on NixOS
++  if (runtime_mode == GRD_RUNTIME_MODE_SYSTEM)
++    return TRUE;
++
+   get_systemd_unit_info (runtime_mode, &bus_type, &unit);
+
+   connection = g_bus_get_sync (bus_type, NULL, error);
diff --git a/pkgs/by-name/gn/gnome-remote-desktop/package.nix b/pkgs/by-name/gn/gnome-remote-desktop/package.nix
index c59dcfaf7316..819e467c9859 100644
--- a/pkgs/by-name/gn/gnome-remote-desktop/package.nix
+++ b/pkgs/by-name/gn/gnome-remote-desktop/package.nix
@@ -42,6 +42,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-CJBJEZ4fJEL+l3PwKFNlztwgf0y8fOmvOI4VNmjisXE=";
   };
 
+  patches = [
+    ./0001-pkexec-path.patch
+    ./0002-immutable-systemd.patch
+  ];
+
   nativeBuildInputs = [
     meson
     ninja
