From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] gnused: migrate to by-name
Date: Sun, 25 Oct 2026 02:02:51 +0000
Message-ID: <578599.patch.0bd5a179efa6@nixpkgs.nixlore.dev>
In-Reply-To: <578599@nixpkgs.nixlore.dev>
References: <578599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578599/commits/0bd5a179efa6a6c244b8775e0aa62e868400c92b
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnused/package.nix | 57 ++++++++++++++++++++++++++++++
 pkgs/tools/text/gnused/default.nix | 57 ------------------------------
 pkgs/top-level/all-packages.nix    |  2 --
 3 files changed, 57 insertions(+), 59 deletions(-)
 create mode 100644 pkgs/by-name/gn/gnused/package.nix
 delete mode 100644 pkgs/tools/text/gnused/default.nix

diff --git a/pkgs/by-name/gn/gnused/package.nix b/pkgs/by-name/gn/gnused/package.nix
new file mode 100644
index 000000000000..ba45205c1359
--- /dev/null
+++ b/pkgs/by-name/gn/gnused/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  updateAutotoolsGnuConfigScriptsHook,
+  perl,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gnused";
+  version = "4.10";
+
+  src = fetchurl {
+    url = "mirror://gnu/sed/sed-${finalAttrs.version}.tar.xz";
+    hash = "sha256-uOchgrLslqNXTimYxHt6qmTMIM4ADY6awxPMB87PKMc=";
+  };
+
+  outputs = [
+    "out"
+    "info"
+  ];
+
+  nativeBuildInputs = [
+    updateAutotoolsGnuConfigScriptsHook
+    perl
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  preConfigure = "patchShebangs ./build-aux/help2man";
+
+  # Prevents attempts of running 'help2man' on cross-built binaries.
+  env = lib.optionalAttrs (stdenv.hostPlatform != stdenv.buildPlatform) {
+    PERL = "missing";
+  };
+
+  meta = {
+    homepage = "https://www.gnu.org/software/sed/";
+    description = "GNU sed, a batch stream editor";
+
+    longDescription = ''
+      Sed (stream editor) isn't really a true text editor or text
+      processor.  Instead, it is used to filter text, i.e., it takes
+      text input and performs some operation (or set of operations) on
+      it and outputs the modified text.  Sed is typically used for
+      extracting part of a file using pattern matching or substituting
+      multiple occurrences of a string within a file.
+    '';
+
+    license = lib.licenses.gpl3Plus;
+
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ mic92 ];
+    mainProgram = "sed";
+  };
+})
diff --git a/pkgs/tools/text/gnused/default.nix b/pkgs/tools/text/gnused/default.nix
deleted file mode 100644
index ba45205c1359..000000000000
--- a/pkgs/tools/text/gnused/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  updateAutotoolsGnuConfigScriptsHook,
-  perl,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gnused";
-  version = "4.10";
-
-  src = fetchurl {
-    url = "mirror://gnu/sed/sed-${finalAttrs.version}.tar.xz";
-    hash = "sha256-uOchgrLslqNXTimYxHt6qmTMIM4ADY6awxPMB87PKMc=";
-  };
-
-  outputs = [
-    "out"
-    "info"
-  ];
-
-  nativeBuildInputs = [
-    updateAutotoolsGnuConfigScriptsHook
-    perl
-  ];
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  preConfigure = "patchShebangs ./build-aux/help2man";
-
-  # Prevents attempts of running 'help2man' on cross-built binaries.
-  env = lib.optionalAttrs (stdenv.hostPlatform != stdenv.buildPlatform) {
-    PERL = "missing";
-  };
-
-  meta = {
-    homepage = "https://www.gnu.org/software/sed/";
-    description = "GNU sed, a batch stream editor";
-
-    longDescription = ''
-      Sed (stream editor) isn't really a true text editor or text
-      processor.  Instead, it is used to filter text, i.e., it takes
-      text input and performs some operation (or set of operations) on
-      it and outputs the modified text.  Sed is typically used for
-      extracting part of a file using pattern matching or substituting
-      multiple occurrences of a string within a file.
-    '';
-
-    license = lib.licenses.gpl3Plus;
-
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ mic92 ];
-    mainProgram = "sed";
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a023bd9ee746..380a13b24acd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1975,8 +1975,6 @@ with pkgs;
     guiSupport = false;
   };
 
-  gnused = callPackage ../tools/text/gnused { };
-
   inherit (callPackage ../development/tools/godot { })
     godot3
     godot3-export-templates
