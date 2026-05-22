From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gnome-control-center: treat linked services as enabled
Date: Fri, 22 May 2026 19:17:06 +0000
Message-ID: <523122.patch.ceebb12042b3@nixpkgs.nixlore.dev>
In-Reply-To: <523122@nixpkgs.nixlore.dev>
References: <523122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523122/commits/ceebb12042b3b8029086b023ee343405ef1a8a2f
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gn/gnome-control-center/package.nix       |  1 +
 .../treat-linked-services-as-enabled.patch    | 23 +++++++++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/by-name/gn/gnome-control-center/treat-linked-services-as-enabled.patch

diff --git a/pkgs/by-name/gn/gnome-control-center/package.nix b/pkgs/by-name/gn/gnome-control-center/package.nix
index 6fdf165b7ec8..4b11b24472ac 100644
--- a/pkgs/by-name/gn/gnome-control-center/package.nix
+++ b/pkgs/by-name/gn/gnome-control-center/package.nix
@@ -90,6 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
       inherit glibc tzdata shadow;
       inherit cups networkmanagerapplet;
     })
+    ./treat-linked-services-as-enabled.patch
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/gn/gnome-control-center/treat-linked-services-as-enabled.patch b/pkgs/by-name/gn/gnome-control-center/treat-linked-services-as-enabled.patch
new file mode 100644
index 000000000000..6e38df281608
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-control-center/treat-linked-services-as-enabled.patch
@@ -0,0 +1,23 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: winston <hey@winston.sh>
+Date: Tue, 19 May 2026 22:21:23 +0200
+Subject: [PATCH] system: treat "linked" services as enabled
+
+This will enable the "Remote Desktop" panel.
+---
+ panels/system/cc-systemd-service.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/panels/system/cc-systemd-service.c b/panels/system/cc-systemd-service.c
+index 841f10f32..2cf7f9127 100644
+--- a/panels/system/cc-systemd-service.c
++++ b/panels/system/cc-systemd-service.c
+@@ -58,7 +58,7 @@ cc_get_service_state (const char *service,
+   }
+ 
+   g_variant_get_child (unit_path_variant, 0, "&s", &state);
+-  if (g_strcmp0 (state, "enabled") == 0)
++  if (g_strcmp0 (state, "enabled") == 0 || g_strcmp0 (state, "linked") == 0)
+     return CC_SERVICE_STATE_ENABLED;
+   if (g_strcmp0 (state, "disabled") == 0)
+     return CC_SERVICE_STATE_DISABLED;
