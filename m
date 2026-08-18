From: "Brian McGillion" <bmg.avoin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.uefi-firmware-parser: fix pname to match dist metadata
Date: Tue, 18 Aug 2026 21:33:59 +0000
Message-ID: <554072.patch.d0008c43e474@nixpkgs.nixlore.dev>
In-Reply-To: <554072@nixpkgs.nixlore.dev>
References: <554072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554072/commits/d0008c43e474a62d401d9e67831fd91f6d2f9746
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream declares name="uefi_firmware", so pythonMetadataCheckHook fails
with PackageNotFoundError, breaking this package and binwalk.

Signed-off-by: Brian McGillion <bmg.avoin@gmail.com>
---
 .../ue/uefi-firmware-parser/package.nix       |  8 +++-
 .../uefi-firmware-parser/default.nix          | 42 ------------------
 .../python-modules/uefi-firmware/default.nix  | 44 +++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 5 files changed, 53 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/development/python-modules/uefi-firmware-parser/default.nix
 create mode 100644 pkgs/development/python-modules/uefi-firmware/default.nix

diff --git a/pkgs/by-name/ue/uefi-firmware-parser/package.nix b/pkgs/by-name/ue/uefi-firmware-parser/package.nix
index 70df43486d3f..dca4b12db007 100644
--- a/pkgs/by-name/ue/uefi-firmware-parser/package.nix
+++ b/pkgs/by-name/ue/uefi-firmware-parser/package.nix
@@ -1 +1,7 @@
-{ python3Packages }: with python3Packages; toPythonApplication uefi-firmware-parser
+{ python3Packages }:
+
+# The Python distribution is `uefi_firmware`, but the project and its binary are
+# `uefi-firmware-parser`, so the application keeps that name.
+(python3Packages.toPythonApplication python3Packages.uefi-firmware).overrideAttrs {
+  pname = "uefi-firmware-parser";
+}
diff --git a/pkgs/development/python-modules/uefi-firmware-parser/default.nix b/pkgs/development/python-modules/uefi-firmware-parser/default.nix
deleted file mode 100644
index de95d2f5a495..000000000000
--- a/pkgs/development/python-modules/uefi-firmware-parser/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  fetchFromGitHub,
-  lib,
-  buildPythonPackage,
-  nix-update-script,
-  setuptools,
-  setuptools-scm,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "uefi-firmware-parser";
-  version = "1.16";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "theopolis";
-    repo = "uefi-firmware-parser";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-2vYTOC7cOiQXPMhYM+hqmFyCJeXCkx6RSxgaTIZqbds=";
-  };
-
-  build-system = [
-    setuptools
-    setuptools-scm
-  ];
-
-  pythonRemoveDeps = [ "future" ];
-
-  pythonImportsCheck = [ "uefi_firmware" ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Tool for parsing, extracting, and recreating UEFI firmware volumes";
-    homepage = "https://github.com/theopolis/uefi-firmware-parser";
-    changelog = "https://github.com/theopolis/uefi-firmware-parser/releases/tag/${finalAttrs.src.rev}";
-    license = lib.licenses.mit;
-    mainProgram = "uefi-firmware-parser";
-    maintainers = [ lib.maintainers.elliotberman ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/development/python-modules/uefi-firmware/default.nix b/pkgs/development/python-modules/uefi-firmware/default.nix
new file mode 100644
index 000000000000..753960c80e3c
--- /dev/null
+++ b/pkgs/development/python-modules/uefi-firmware/default.nix
@@ -0,0 +1,44 @@
+{
+  fetchFromGitHub,
+  lib,
+  buildPythonPackage,
+  nix-update-script,
+  setuptools,
+  setuptools-scm,
+}:
+
+buildPythonPackage (finalAttrs: {
+  # The distribution is published as `uefi_firmware`; the project and its
+  # binary are `uefi-firmware-parser`.
+  pname = "uefi_firmware";
+  version = "1.16";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "theopolis";
+    repo = "uefi-firmware-parser";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2vYTOC7cOiQXPMhYM+hqmFyCJeXCkx6RSxgaTIZqbds=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  pythonRemoveDeps = [ "future" ];
+
+  pythonImportsCheck = [ "uefi_firmware" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool for parsing, extracting, and recreating UEFI firmware volumes";
+    homepage = "https://github.com/theopolis/uefi-firmware-parser";
+    changelog = "https://github.com/theopolis/uefi-firmware-parser/releases/tag/${finalAttrs.src.rev}";
+    license = lib.licenses.mit;
+    mainProgram = "uefi-firmware-parser";
+    maintainers = [ lib.maintainers.elliotberman ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index a7f2aeb80403..9b182d44284c 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -739,6 +739,7 @@ mapAliases {
   typesystem = throw "'typesystem' has been removed as it was broken, unmaintained, and archived upstream"; # Added 2025-11-27
   typical = throw "'typical' has been removed as it was broken and archived upstream"; # Added 2025-11-27
   uamqp = throw "'uamqp' has been removed because it is broken and unmaintained."; # added 2025-06-11
+  uefi-firmware-parser = uefi-firmware; # Added 2026-08-19
   ufoLib2 = throw "'ufoLib2' has been renamed to/replaced by 'ufolib2'"; # Converted to throw 2025-10-29
   unicode-slugify = throw "'unicode-slugify' has been removed because it was broken and unmaintained. Consider using 'python-slugify' instead."; # added 2025-10-05
   unifi = throw "'unifi' has been removed as upstream was archived in 2017"; # Added 2025-08-25
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5327a16b3038..5ebf2e7968d7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21777,7 +21777,7 @@ self: super: with self; {
     inherit (pkgs) libx11 libxext;
   };
 
-  uefi-firmware-parser = callPackage ../development/python-modules/uefi-firmware-parser { };
+  uefi-firmware = callPackage ../development/python-modules/uefi-firmware { };
 
   ufal-chu-liu-edmonds = callPackage ../development/python-modules/ufal-chu-liu-edmonds { };
 
