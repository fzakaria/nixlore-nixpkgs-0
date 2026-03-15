From: "Thomas FitzGerald" <tomrfitz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.anki-mac-helper: init at 25.09.2
Date: Sun, 15 Mar 2026 04:52:32 +0000
Message-ID: <499992.patch.bf8fce55ec27@nixpkgs.nixlore.dev>
In-Reply-To: <499992@nixpkgs.nixlore.dev>
References: <499992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499992/commits/bf8fce55ec279bd009d02141ea96c78cb0c48533
X-GitHub-Login: tomrfitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../anki-mac-helper/default.nix               | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/anki-mac-helper/default.nix

diff --git a/pkgs/development/python-modules/anki-mac-helper/default.nix b/pkgs/development/python-modules/anki-mac-helper/default.nix
new file mode 100644
index 000000000000..9197c5e2cdad
--- /dev/null
+++ b/pkgs/development/python-modules/anki-mac-helper/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  stdenv,
+  anki,
+  hatchling,
+  swift,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "anki-mac-helper";
+  inherit (anki) version src;
+  pyproject = true;
+
+  sourceRoot = "${finalAttrs.src.name}/qt/mac";
+
+  build-system = [ hatchling ];
+  nativeBuildInputs = [ swift ];
+
+  # This is intended to emulate github:ankitects/anki/qt/mac/helper_build.py,
+  # but targets the platform directly instead of universal binary + lipo.
+  preBuild = ''
+    swiftc \
+      -target ${stdenv.hostPlatform.darwinArch}-apple-macos11 \
+      -emit-library \
+      -module-name ankihelper \
+      -O \
+      *.swift \
+      -o anki_mac_helper/libankihelper.dylib
+  '';
+
+  pythonImportsCheck = [ "anki_mac_helper" ];
+
+  meta = {
+    description = "Small support library for Anki on Macs";
+    homepage = "https://github.com/ankitects/anki";
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+    platforms = lib.platforms.darwin;
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [
+      euank
+      junestepp
+      oxij
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 93ab040a9b82..b28f07a24787 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -760,6 +760,10 @@ self: super: with self; {
 
   anki-audio = callPackage ../development/python-modules/anki-audio { };
 
+  anki-mac-helper = callPackage ../development/python-modules/anki-mac-helper {
+    inherit (pkgs) swift;
+  };
+
   anndata = callPackage ../development/python-modules/anndata { };
 
   annexremote = callPackage ../development/python-modules/annexremote { };
