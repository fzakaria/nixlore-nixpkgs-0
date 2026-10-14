From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pkgConfigCheckHook: init
Date: Wed, 14 Oct 2026 06:57:06 +0000
Message-ID: <573917.patch.75888839a143@nixpkgs.nixlore.dev>
In-Reply-To: <573917@nixpkgs.nixlore.dev>
References: <573917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573917/commits/75888839a1439031a1a7d54d374a99e2f0508588
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../by-name/pk/pkgConfigCheckHook/package.nix | 15 ++++++++
 .../pkgConfigCheckHook/pkgConfigCheckHook.sh  | 34 +++++++++++++++++++
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/pk/pkgConfigCheckHook/package.nix
 create mode 100644 pkgs/by-name/pk/pkgConfigCheckHook/pkgConfigCheckHook.sh

diff --git a/pkgs/by-name/pk/pkgConfigCheckHook/package.nix b/pkgs/by-name/pk/pkgConfigCheckHook/package.nix
new file mode 100644
index 000000000000..fd89df96c271
--- /dev/null
+++ b/pkgs/by-name/pk/pkgConfigCheckHook/package.nix
@@ -0,0 +1,15 @@
+{
+  lib,
+  makeSetupHook,
+  buildPackages,
+}:
+
+makeSetupHook {
+  name = "pkg-config-check-hook";
+
+  propagatedNativeBuildInputs = [ buildPackages.pkg-config ];
+
+  substitutions = {
+    pkgconfig = lib.getExe buildPackages.pkg-config;
+  };
+} ./pkgConfigCheckHook.sh
diff --git a/pkgs/by-name/pk/pkgConfigCheckHook/pkgConfigCheckHook.sh b/pkgs/by-name/pk/pkgConfigCheckHook/pkgConfigCheckHook.sh
new file mode 100644
index 000000000000..195250059c02
--- /dev/null
+++ b/pkgs/by-name/pk/pkgConfigCheckHook/pkgConfigCheckHook.sh
@@ -0,0 +1,34 @@
+# shellcheck shell=bash
+
+pkgConfigCheckHook() {
+  if [[ -z "${pkgConfigModules[*]-}" ]]; then
+    nixErrorLog "pkgConfigModules is empty or unset"
+    exit 1
+  fi
+
+  # some packages put .pc in $dev, others in $out, and there's probably more
+  for output in $(getAllOutputNames); do
+    addToSearchPath PKG_CONFIG_PATH "${!output}/lib/pkgconfig"
+    addToSearchPath PKG_CONFIG_PATH "${!output}/share/pkgconfig"
+  done
+
+  # Module names do not contain spaces
+  # shellcheck disable=SC2206,2048
+  for moduleName in ${pkgConfigModules[*]-}; do
+    if ! moduleVersion="$(@pkgconfig@ --modversion "$moduleName")"; then
+      nixErrorLog "pkg-config module $moduleName not found"
+      exit 1
+    fi
+    nixInfoLog "pkg-config module $moduleName has version $moduleVersion"
+
+    if [[ -z "${dontPkgConfigCheckVersion-}" && "$moduleVersion" != "$version" ]]; then
+      nixErrorLog "pkg-config module $moduleName has version $moduleVersion, expected $version"
+      exit 1
+    fi
+  done
+}
+
+if [[ -z "${dontPkgConfigCheck-}" ]]; then
+  echo "Using pkgConfigCheckHook"
+  preInstallCheckHooks+=(pkgConfigCheckHook)
+fi
