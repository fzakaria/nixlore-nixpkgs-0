From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sosreport: rename to sos
Date: Sat, 07 Nov 2026 17:22:47 +0000
Message-ID: <584585.patch.afb574d33894@nixpkgs.nixlore.dev>
In-Reply-To: <584585@nixpkgs.nixlore.dev>
References: <584585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584585/commits/afb574d33894f94178bce7ca5eac6b2b4ec676ec
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sos/os-release.patch       |  9 ++++
 pkgs/by-name/so/sos/package.nix            | 53 ++++++++++++++++++++++
 pkgs/by-name/so/sosreport/os-release.patch |  9 ----
 pkgs/by-name/so/sosreport/package.nix      | 53 ----------------------
 pkgs/top-level/aliases.nix                 |  1 +
 5 files changed, 63 insertions(+), 62 deletions(-)
 create mode 100644 pkgs/by-name/so/sos/os-release.patch
 create mode 100644 pkgs/by-name/so/sos/package.nix
 delete mode 100644 pkgs/by-name/so/sosreport/os-release.patch
 delete mode 100644 pkgs/by-name/so/sosreport/package.nix

diff --git a/pkgs/by-name/so/sos/os-release.patch b/pkgs/by-name/so/sos/os-release.patch
new file mode 100644
index 000000000000..212727c0772d
--- /dev/null
+++ b/pkgs/by-name/so/sos/os-release.patch
@@ -0,0 +1,9 @@
+--- a/sos/policies/distros/__init__.py
++++ b/sos/policies/distros/__init__.py
+@@ -128,6 +128,8 @@
+             return True
+         # next check os-release for a NAME or ID value we expect
++        if not os.path.exists(OS_RELEASE):
++            return False
+         with open(OS_RELEASE, "r", encoding='utf-8') as f:
+             return _check_release(f.read())
diff --git a/pkgs/by-name/so/sos/package.nix b/pkgs/by-name/so/sos/package.nix
new file mode 100644
index 000000000000..27c5f8b6ef30
--- /dev/null
+++ b/pkgs/by-name/so/sos/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  gettext,
+}:
+
+python3Packages.buildPythonPackage rec {
+  pname = "sos";
+  version = "4.11.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "sosreport";
+    repo = "sos";
+    tag = version;
+    hash = "sha256-abMH0s+ZfLAURBJrZtTmDczuS5Id3ko0lTKfvp3OJqU=";
+  };
+
+  build-system = [ python3Packages.setuptools ];
+
+  patches = [
+    ./os-release.patch
+  ];
+
+  nativeBuildInputs = [
+    gettext
+  ];
+
+  dependencies = with python3Packages; [
+    packaging
+    pexpect
+    python-magic
+    pyyaml
+  ];
+
+  # requires avocado-framework 94.0, latest version as of writing is 96.0
+  doCheck = false;
+
+  preCheck = ''
+    export PYTHONPATH=$PWD/tests:$PYTHONPATH
+  '';
+
+  pythonImportsCheck = [ "sos" ];
+
+  meta = {
+    description = "Unified tool for collecting system logs and other debug information";
+    homepage = "https://github.com/sosreport/sos";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/so/sosreport/os-release.patch b/pkgs/by-name/so/sosreport/os-release.patch
deleted file mode 100644
index 212727c0772d..000000000000
--- a/pkgs/by-name/so/sosreport/os-release.patch
+++ /dev/null
@@ -1,9 +0,0 @@
---- a/sos/policies/distros/__init__.py
-+++ b/sos/policies/distros/__init__.py
-@@ -128,6 +128,8 @@
-             return True
-         # next check os-release for a NAME or ID value we expect
-+        if not os.path.exists(OS_RELEASE):
-+            return False
-         with open(OS_RELEASE, "r", encoding='utf-8') as f:
-             return _check_release(f.read())
diff --git a/pkgs/by-name/so/sosreport/package.nix b/pkgs/by-name/so/sosreport/package.nix
deleted file mode 100644
index eb9a7fbc1987..000000000000
--- a/pkgs/by-name/so/sosreport/package.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-  gettext,
-}:
-
-python3Packages.buildPythonPackage rec {
-  pname = "sosreport";
-  version = "4.11.2";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "sosreport";
-    repo = "sos";
-    tag = version;
-    hash = "sha256-abMH0s+ZfLAURBJrZtTmDczuS5Id3ko0lTKfvp3OJqU=";
-  };
-
-  build-system = [ python3Packages.setuptools ];
-
-  patches = [
-    ./os-release.patch
-  ];
-
-  nativeBuildInputs = [
-    gettext
-  ];
-
-  dependencies = with python3Packages; [
-    packaging
-    pexpect
-    python-magic
-    pyyaml
-  ];
-
-  # requires avocado-framework 94.0, latest version as of writing is 96.0
-  doCheck = false;
-
-  preCheck = ''
-    export PYTHONPATH=$PWD/tests:$PYTHONPATH
-  '';
-
-  pythonImportsCheck = [ "sos" ];
-
-  meta = {
-    description = "Unified tool for collecting system logs and other debug information";
-    homepage = "https://github.com/sosreport/sos";
-    license = lib.licenses.gpl2Plus;
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 2d351f01132a..1a50d2b0e6f8 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2513,6 +2513,7 @@ mapAliases {
   soldat-unstable = throw "'soldat-unstable' has been renamed to/replaced by 'opensoldat'"; # Converted to throw 2025-10-27
   somatic-sniper = throw "somatic-sniper has been removed as it was archived in 2020 and fails to build."; # Added 2025-10-14
   sonusmix = throw "'sonusmix' has been removed due to lack of maintenance"; # Added 2025-08-27
+  sosreport = warnAlias "'sosreport' has been renamed to 'sos'" sos; # Added 2026-11-07
   soulseekqt = throw "'soulseekqt' has been removed due to lack of maintenance in Nixpkgs in a long time. Consider using 'nicotine-plus' or 'slskd' instead."; # Added 2025-06-07
   soundfont-generaluser = warnAlias "'soundfont-generaluser' has been renamed to 'soundfont-generaluser-gs'" soundfont-generaluser-gs; # Added 2026-02-26
   soundkonverter = throw "'soundkonverter' has been dropped as it depends on KDE Gear 5, and is unmaintained"; # Added 2025-08-20
