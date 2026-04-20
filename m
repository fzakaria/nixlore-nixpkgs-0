From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rfkill_udev: migrate to by-name
Date: Mon, 20 Apr 2026 17:36:13 +0000
Message-ID: <511807.patch.04b7016a86e0@nixpkgs.nixlore.dev>
In-Reply-To: <511807@nixpkgs.nixlore.dev>
References: <511807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511807/commits/04b7016a86e046456f0a37be0bc4cccc44b62266
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rf/rfkill_udev/package.nix      | 68 ++++++++++++++++++++
 pkgs/by-name/rf/rfkill_udev/rfkill-hook.sh   | 19 ++++++
 pkgs/os-specific/linux/rfkill/rfkill-hook.sh | 19 ------
 pkgs/os-specific/linux/rfkill/udev.nix       | 68 --------------------
 pkgs/top-level/all-packages.nix              |  2 -
 5 files changed, 87 insertions(+), 89 deletions(-)
 create mode 100644 pkgs/by-name/rf/rfkill_udev/package.nix
 create mode 100755 pkgs/by-name/rf/rfkill_udev/rfkill-hook.sh
 delete mode 100755 pkgs/os-specific/linux/rfkill/rfkill-hook.sh
 delete mode 100644 pkgs/os-specific/linux/rfkill/udev.nix

diff --git a/pkgs/by-name/rf/rfkill_udev/package.nix b/pkgs/by-name/rf/rfkill_udev/package.nix
new file mode 100644
index 000000000000..bf870ff10a69
--- /dev/null
+++ b/pkgs/by-name/rf/rfkill_udev/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  replaceVarsWith,
+  udevCheckHook,
+}:
+
+# Provides a facility to hook into rfkill changes.
+#
+# Exemplary usage:
+#
+# Add this package to udev.packages, e.g.:
+#   udev.packages = [ pkgs.rfkill_udev ];
+#
+# Add a hook script in the managed etc directory, e.g.:
+#   etc."rfkill.hook" = {
+#     mode = "0755";
+#     text = ''
+#       #!${pkgs.runtimeShell}
+#
+#       if [ "$RFKILL_STATE" -eq "1" ]; then
+#         exec ${config.system.build.upstart}/sbin/initctl emit -n antenna-on
+#       else
+#         exec ${config.system.build.upstart}/sbin/initctl emit -n antenna-off
+#       fi
+#     '';
+#   }
+
+# Note: this package does not need the binaries
+# in the rfkill package.
+
+let
+  rfkillHook = replaceVarsWith {
+    replacements = { inherit (stdenv) shell; };
+    isExecutable = true;
+    src = ./rfkill-hook.sh;
+  };
+in
+stdenv.mkDerivation {
+  name = "rfkill-udev";
+
+  nativeBuildInputs = [
+    udevCheckHook
+  ];
+
+  doInstallCheck = true;
+
+  dontUnpack = true;
+  dontBuild = true;
+
+  installPhase = ''
+    mkdir -p "$out/etc/udev/rules.d/";
+    cat > "$out/etc/udev/rules.d/90-rfkill.rules" << EOF
+      SUBSYSTEM=="rfkill", ATTR{type}=="wlan", RUN+="$out/bin/rfkill-hook.sh"
+    EOF
+
+    mkdir -p "$out/bin/";
+    cp ${rfkillHook} "$out/bin/rfkill-hook.sh"
+  '';
+
+  meta = {
+    homepage = "http://wireless.kernel.org/en/users/Documentation/rfkill";
+    description = "Rules+hook for udev to catch rfkill state changes";
+    mainProgram = "rfkill-hook.sh";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/by-name/rf/rfkill_udev/rfkill-hook.sh b/pkgs/by-name/rf/rfkill_udev/rfkill-hook.sh
new file mode 100755
index 000000000000..75716e40daee
--- /dev/null
+++ b/pkgs/by-name/rf/rfkill_udev/rfkill-hook.sh
@@ -0,0 +1,19 @@
+#!@shell@
+
+# Executes a hook in case of a change to the
+# rfkill state. The hook can be passed as
+# environment variable, or present as executable
+# file.
+
+if [ -z "$RFKILL_STATE" ]; then
+  echo "rfkill-hook: error: RFKILL_STATE variable not set"
+  exit 1
+fi
+
+if [ -x /run/current-system/etc/rfkill.hook ]; then
+  exec /run/current-system/etc/rfkill.hook
+elif [ ! -z "$RFKILL_HOOK" ]; then
+  exec $RFKILL_HOOK
+else
+  echo "rfkill-hook: $RFKILL_STATE"
+fi
diff --git a/pkgs/os-specific/linux/rfkill/rfkill-hook.sh b/pkgs/os-specific/linux/rfkill/rfkill-hook.sh
deleted file mode 100755
index 75716e40daee..000000000000
--- a/pkgs/os-specific/linux/rfkill/rfkill-hook.sh
+++ /dev/null
@@ -1,19 +0,0 @@
-#!@shell@
-
-# Executes a hook in case of a change to the
-# rfkill state. The hook can be passed as
-# environment variable, or present as executable
-# file.
-
-if [ -z "$RFKILL_STATE" ]; then
-  echo "rfkill-hook: error: RFKILL_STATE variable not set"
-  exit 1
-fi
-
-if [ -x /run/current-system/etc/rfkill.hook ]; then
-  exec /run/current-system/etc/rfkill.hook
-elif [ ! -z "$RFKILL_HOOK" ]; then
-  exec $RFKILL_HOOK
-else
-  echo "rfkill-hook: $RFKILL_STATE"
-fi
diff --git a/pkgs/os-specific/linux/rfkill/udev.nix b/pkgs/os-specific/linux/rfkill/udev.nix
deleted file mode 100644
index bf870ff10a69..000000000000
--- a/pkgs/os-specific/linux/rfkill/udev.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  lib,
-  stdenv,
-  replaceVarsWith,
-  udevCheckHook,
-}:
-
-# Provides a facility to hook into rfkill changes.
-#
-# Exemplary usage:
-#
-# Add this package to udev.packages, e.g.:
-#   udev.packages = [ pkgs.rfkill_udev ];
-#
-# Add a hook script in the managed etc directory, e.g.:
-#   etc."rfkill.hook" = {
-#     mode = "0755";
-#     text = ''
-#       #!${pkgs.runtimeShell}
-#
-#       if [ "$RFKILL_STATE" -eq "1" ]; then
-#         exec ${config.system.build.upstart}/sbin/initctl emit -n antenna-on
-#       else
-#         exec ${config.system.build.upstart}/sbin/initctl emit -n antenna-off
-#       fi
-#     '';
-#   }
-
-# Note: this package does not need the binaries
-# in the rfkill package.
-
-let
-  rfkillHook = replaceVarsWith {
-    replacements = { inherit (stdenv) shell; };
-    isExecutable = true;
-    src = ./rfkill-hook.sh;
-  };
-in
-stdenv.mkDerivation {
-  name = "rfkill-udev";
-
-  nativeBuildInputs = [
-    udevCheckHook
-  ];
-
-  doInstallCheck = true;
-
-  dontUnpack = true;
-  dontBuild = true;
-
-  installPhase = ''
-    mkdir -p "$out/etc/udev/rules.d/";
-    cat > "$out/etc/udev/rules.d/90-rfkill.rules" << EOF
-      SUBSYSTEM=="rfkill", ATTR{type}=="wlan", RUN+="$out/bin/rfkill-hook.sh"
-    EOF
-
-    mkdir -p "$out/bin/";
-    cp ${rfkillHook} "$out/bin/rfkill-hook.sh"
-  '';
-
-  meta = {
-    homepage = "http://wireless.kernel.org/en/users/Documentation/rfkill";
-    description = "Rules+hook for udev to catch rfkill state changes";
-    mainProgram = "rfkill-hook.sh";
-    platforms = lib.platforms.linux;
-    license = lib.licenses.mit;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ab8455c00766..888a0836ce6e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7578,8 +7578,6 @@ with pkgs;
     }
   );
 
-  rfkill_udev = callPackage ../os-specific/linux/rfkill/udev.nix { };
-
   sgx-psw = callPackage ../os-specific/linux/sgx/psw {
     protobuf = protobuf_33;
   };
