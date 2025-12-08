From: "June Stepp" <git@junestepp.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ankiAddons.recolor: 3.1 -> 3.3
Date: Mon, 08 Dec 2025 21:01:20 +0000
Message-ID: <469101.patch.7076d67d7f0f@nixpkgs.nixlore.dev>
In-Reply-To: <469101@nixpkgs.nixlore.dev>
References: <469101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469101/commits/7076d67d7f0ff7b03d4eb5cfc2d4ea316c8e8bf3
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../an/anki/addons/recolor/default.nix        | 43 +++++++++++++++++--
 ...onfig-version-when-migration-happens.patch | 30 +++++++++++++
 2 files changed, 69 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/an/anki/addons/recolor/only-update-config-version-when-migration-happens.patch

diff --git a/pkgs/by-name/an/anki/addons/recolor/default.nix b/pkgs/by-name/an/anki/addons/recolor/default.nix
index 3a6fd9e05910..249fac0f9f01 100644
--- a/pkgs/by-name/an/anki/addons/recolor/default.nix
+++ b/pkgs/by-name/an/anki/addons/recolor/default.nix
@@ -6,21 +6,56 @@
 }:
 anki-utils.buildAnkiAddon (finalAttrs: {
   pname = "recolor";
-  version = "3.1";
+  version = "3.3";
   src = fetchFromGitHub {
     owner = "AnKing-VIP";
     repo = "AnkiRecolor";
     tag = finalAttrs.version;
     sparseCheckout = [ "src/addon" ];
-    hash = "sha256-28DJq2l9DP8O6OsbNQCZ0pm4S6CQ3Yz0Vfvlj+iQw8Y=";
+    hash = "sha256-Rfie1m4wfwZvmxxFngt1tky1j5dIZKX7c64A1pSbE3c=";
   };
   sourceRoot = "${finalAttrs.src.name}/src/addon";
+
+  patches = [
+    # With this patch, Nix users only need to update their ReColor config when a
+    # migration happens rather than on every update.
+    # Upstream always wants the last used addon version in the config file in case an
+    # update corrupts the config. That isn't a concern here, since the config is
+    # readonly with Nix.
+    ./only-update-config-version-when-migration-happens.patch
+  ];
+
   passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "ReColor your Anki desktop to whatever aesthetic you like";
+    longDescription = ''
+      This add-on must be configured with a theme to use. You can find some pre-made
+      themes at <https://github.com/AnKing-VIP/AnkiRecolor/wiki/Themes>.
+
+      Example:
+
+      ```nix
+      pkgs.ankiAddons.recolor.withConfig {
+        config = {
+          colors = {
+            ACCENT_CARD = [
+              "Card mode"
+              "#cba6f7"
+              "#cba6f7"
+              "--accent-card"
+            ];
+            # ...
+          };
+          version = {
+            major = 3;
+            minor = 1;
+          };
+        };
+      }
+      ```
+    '';
     homepage = "https://github.com/AnKing-VIP/AnkiRecolor";
-    # No license file, but it can be assumed to be AGPL3 based on
-    # https://ankiweb.net/account/terms.
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ junestepp ];
   };
diff --git a/pkgs/by-name/an/anki/addons/recolor/only-update-config-version-when-migration-happens.patch b/pkgs/by-name/an/anki/addons/recolor/only-update-config-version-when-migration-happens.patch
new file mode 100644
index 000000000000..ab927b4b44a7
--- /dev/null
+++ b/pkgs/by-name/an/anki/addons/recolor/only-update-config-version-when-migration-happens.patch
@@ -0,0 +1,30 @@
+From b291ccbc93fec594346ed9590618c4b740f447fe Mon Sep 17 00:00:00 2001
+From: June Stepp <git@junestepp.me>
+Date: Thu, 9 Oct 2025 16:43:16 -0500
+Subject: [PATCH] Only update config version when migration happens
+
+---
+ migrate.py | 9 +++++----
+ 1 file changed, 5 insertions(+), 4 deletions(-)
+
+diff --git a/migrate.py b/migrate.py
+index c84e0c1..7138748 100644
+--- a/migrate.py
++++ b/migrate.py
+@@ -18,11 +18,12 @@ def maybe_migrate_config(conf: ConfigManager) -> None:
+         v2_to_v3(conf)
+     elif version < "3.0":
+         v2_to_v3(conf)
++    else:
++        return
+ 
+-    if version != version_string:
+-        conf["version.major"] = int(version_string.split(".")[0])
+-        conf["version.minor"] = int(version_string.split(".")[1])
+-        conf.save()
++    conf["version.major"] = int(version_string.split(".")[0])
++    conf["version.minor"] = int(version_string.split(".")[1])
++    conf.save()
+ 
+ # some versions of v2 may be incorrectly in -1.-1
+ def detect_v2(conf: ConfigManager) -> bool:
