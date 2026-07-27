From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.brother-ql-next: rename from brother-ql
Date: Mon, 27 Jul 2026 19:47:54 +0000
Message-ID: <546407.patch.164321ffcce7@nixpkgs.nixlore.dev>
In-Reply-To: <546407@nixpkgs.nixlore.dev>
References: <546407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546407/commits/164321ffcce7e068fed6d0dc0dbb266bce059dd8
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../brother-ql-next/default.nix               | 48 +++++++++++++++++++
 .../python-modules/brother-ql/default.nix     | 48 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 4 files changed, 50 insertions(+), 49 deletions(-)
 create mode 100644 pkgs/development/python-modules/brother-ql-next/default.nix
 delete mode 100644 pkgs/development/python-modules/brother-ql/default.nix

diff --git a/pkgs/development/python-modules/brother-ql-next/default.nix b/pkgs/development/python-modules/brother-ql-next/default.nix
new file mode 100644
index 000000000000..c4ae19020904
--- /dev/null
+++ b/pkgs/development/python-modules/brother-ql-next/default.nix
@@ -0,0 +1,48 @@
+{
+  fetchPypi,
+  buildPythonPackage,
+  setuptools,
+  packbits,
+  pillow,
+  pyusb,
+  click,
+  attrs,
+  jsons,
+  lib,
+}:
+
+buildPythonPackage rec {
+  pname = "brother-ql-next";
+  version = "0.12.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "brother_ql_next";
+    inherit version;
+    hash = "sha256-NTw5hlMJRoABvbteyCYF0Kopc9AjNyuwLSB+zS3RYRQ=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    attrs
+    click
+    jsons
+    packbits
+    pillow
+    pyusb
+  ];
+
+  meta = {
+    description = "Python package for the raster language protocol of the Brother QL series label printers";
+    longDescription = ''
+      Python package for the raster language protocol of the Brother QL series label printers
+      (QL-500, QL-550, QL-570, QL-700, QL-710W, QL-720NW, QL-800, QL-820NWB, QL-1050 and more)
+    '';
+    homepage = "https://github.com/LunarEclipse363/brother_ql_next";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "brother_ql";
+  };
+}
diff --git a/pkgs/development/python-modules/brother-ql/default.nix b/pkgs/development/python-modules/brother-ql/default.nix
deleted file mode 100644
index 0501cb397a41..000000000000
--- a/pkgs/development/python-modules/brother-ql/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  fetchPypi,
-  buildPythonPackage,
-  setuptools,
-  packbits,
-  pillow,
-  pyusb,
-  click,
-  attrs,
-  jsons,
-  lib,
-}:
-
-buildPythonPackage rec {
-  pname = "brother-ql";
-  version = "0.12.0";
-  pyproject = true;
-
-  src = fetchPypi {
-    pname = "brother_ql_next";
-    inherit version;
-    hash = "sha256-NTw5hlMJRoABvbteyCYF0Kopc9AjNyuwLSB+zS3RYRQ=";
-  };
-
-  build-system = [
-    setuptools
-  ];
-
-  dependencies = [
-    attrs
-    click
-    jsons
-    packbits
-    pillow
-    pyusb
-  ];
-
-  meta = {
-    description = "Python package for the raster language protocol of the Brother QL series label printers";
-    longDescription = ''
-      Python package for the raster language protocol of the Brother QL series label printers
-      (QL-500, QL-550, QL-570, QL-700, QL-710W, QL-720NW, QL-800, QL-820NWB, QL-1050 and more)
-    '';
-    homepage = "https://github.com/LunarEclipse363/brother_ql_next";
-    license = lib.licenses.gpl3Only;
-    mainProgram = "brother_ql";
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 1b36c48857c2..98646142a8c4 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -136,6 +136,7 @@ mapAliases {
   BlinkStick = throw "'BlinkStick' has been renamed to/replaced by 'blinkstick'"; # Converted to throw 2025-10-29
   blockchain = throw "'blockchain' has been removed because its source is unavailable"; # added 2026-07-20
   boiboite-opener-framework = throw "'boiboite-opener-framework' has been removed as it was unmaintained upstream"; # Added 2026-03-23
+  brother-ql = brother-ql-next; # Added 2026-08-08
   bsblan = throw "'bsblan' has been renamed to/replaced by 'python-bsblan'"; # Converted to throw 2025-10-29
   bsddb3 = throw "'bsddb3' has been removed because it was deprecated in favor of 'berkeleydb'"; # added 2026-01-20
   bt_proximity = throw "'bt_proximity' has been renamed to/replaced by 'bt-proximity'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 094efe2b65b0..d8a711aa0271 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2658,7 +2658,7 @@ self: super: with self; {
 
   brother = callPackage ../development/python-modules/brother { };
 
-  brother-ql = callPackage ../development/python-modules/brother-ql { };
+  brother-ql-next = callPackage ../development/python-modules/brother-ql-next { };
 
   brotli = callPackage ../development/python-modules/brotli {
     inherit (pkgs) brotli;
