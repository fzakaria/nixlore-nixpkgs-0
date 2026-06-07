From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] mwic: migrate to by-name
Date: Sun, 07 Jun 2026 23:08:19 +0000
Message-ID: <529310.patch.1200bc87a63f@nixpkgs.nixlore.dev>
In-Reply-To: <529310@nixpkgs.nixlore.dev>
References: <529310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529310/commits/1200bc87a63f8738f1efbcb150164b230db2acc2
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/mwic/default.nix | 39 -------------------------
 pkgs/by-name/mw/mwic/package.nix        | 39 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  4 ---
 3 files changed, 39 insertions(+), 43 deletions(-)
 delete mode 100644 pkgs/applications/misc/mwic/default.nix
 create mode 100644 pkgs/by-name/mw/mwic/package.nix

diff --git a/pkgs/applications/misc/mwic/default.nix b/pkgs/applications/misc/mwic/default.nix
deleted file mode 100644
index 9aa8902f416d..000000000000
--- a/pkgs/applications/misc/mwic/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pythonPackages,
-}:
-
-stdenv.mkDerivation rec {
-  version = "0.7.10";
-  pname = "mwic";
-
-  src = fetchurl {
-    url = "https://github.com/jwilk/mwic/releases/download/${version}/${pname}-${version}.tar.gz";
-    sha256 = "sha256-dmIHPehkxpSb78ymVpcPCu4L41coskrHQOg067dprOo=";
-  };
-
-  makeFlags = [ "PREFIX=\${out}" ];
-
-  nativeBuildInputs = [
-    pythonPackages.wrapPython
-  ];
-
-  propagatedBuildInputs = with pythonPackages; [
-    pyenchant
-    regex
-  ];
-
-  postFixup = ''
-    wrapPythonPrograms
-  '';
-
-  meta = {
-    homepage = "http://jwilk.net/software/mwic";
-    description = "Spell-checker that groups possible misspellings and shows them in their contexts";
-    mainProgram = "mwic";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ matthiasbeyer ];
-  };
-}
diff --git a/pkgs/by-name/mw/mwic/package.nix b/pkgs/by-name/mw/mwic/package.nix
new file mode 100644
index 000000000000..46a1cfe0efeb
--- /dev/null
+++ b/pkgs/by-name/mw/mwic/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  python3Packages,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  version = "0.7.10";
+  pname = "mwic";
+
+  src = fetchurl {
+    url = "https://github.com/jwilk/mwic/releases/download/${finalAttrs.version}/mwic-${finalAttrs.version}.tar.gz";
+    sha256 = "sha256-dmIHPehkxpSb78ymVpcPCu4L41coskrHQOg067dprOo=";
+  };
+
+  makeFlags = [ "PREFIX=\${out}" ];
+
+  nativeBuildInputs = [
+    python3Packages.wrapPython
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    pyenchant
+    regex
+  ];
+
+  postFixup = ''
+    wrapPythonPrograms
+  '';
+
+  meta = {
+    homepage = "http://jwilk.net/software/mwic";
+    description = "Spell-checker that groups possible misspellings and shows them in their contexts";
+    mainProgram = "mwic";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ matthiasbeyer ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4757e55b295c..7a470a17d01d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9441,10 +9441,6 @@ with pkgs;
 
   mumble_overlay = (callPackages ../applications/networking/mumble { }).overlay;
 
-  mwic = callPackage ../applications/misc/mwic {
-    pythonPackages = python3Packages;
-  };
-
   netmaker = callPackage ../applications/networking/netmaker { subPackages = [ "." ]; };
   netmaker-full = callPackage ../applications/networking/netmaker { };
 
