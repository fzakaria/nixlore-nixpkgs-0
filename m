From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stumpwm: migrate to by-name
Date: Sat, 09 May 2026 13:38:05 +0000
Message-ID: <518398.patch.d8c0d1e7cb4b@nixpkgs.nixlore.dev>
In-Reply-To: <518398@nixpkgs.nixlore.dev>
References: <518398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518398/commits/d8c0d1e7cb4b804044989c36a101ae93d91c50bb
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/stumpwm/default.nix       | 41 ---------------
 pkgs/by-name/st/stumpwm/package.nix           | 51 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               | 12 -----
 3 files changed, 51 insertions(+), 53 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/stumpwm/default.nix
 create mode 100644 pkgs/by-name/st/stumpwm/package.nix

diff --git a/pkgs/applications/window-managers/stumpwm/default.nix b/pkgs/applications/window-managers/stumpwm/default.nix
deleted file mode 100644
index 13f192272038..000000000000
--- a/pkgs/applications/window-managers/stumpwm/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  autoreconfHook,
-  sbcl,
-  texinfo,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "stumpwm";
-  version = "24.11";
-
-  src = fetchFromGitHub {
-    owner = "stumpwm";
-    repo = "stumpwm";
-    rev = "${finalAttrs.version}";
-    hash = "sha256-Ba2HcAmNcZvnqU0jpLTxsBe8L+4aHbO/oM4Bp/IYEC0=";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    sbcl
-    texinfo
-  ];
-
-  doCheck = true;
-
-  postConfigure = ''
-    export ASDF_OUTPUT_TRANSLATIONS=$(pwd):$(pwd)
-  '';
-
-  meta = {
-    description = "Tiling, keyboard driven window manager";
-    homepage = "https://stumpwm.github.io/";
-    license = lib.licenses.gpl2Plus;
-    mainProgram = "stumpwm";
-    teams = [ lib.teams.lisp ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/by-name/st/stumpwm/package.nix b/pkgs/by-name/st/stumpwm/package.nix
new file mode 100644
index 000000000000..6a2a56f9db0a
--- /dev/null
+++ b/pkgs/by-name/st/stumpwm/package.nix
@@ -0,0 +1,51 @@
+{
+  stdenvNoCC,
+  lib,
+  fetchFromGitHub,
+  autoreconfHook,
+  sbcl,
+  texinfo,
+}:
+
+let
+  sbclWithPkgs = sbcl.withPackages (
+    ps: with ps; [
+      alexandria
+      cl-ppcre
+      clx
+      fiasco
+    ]
+  );
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "stumpwm";
+  version = "24.11";
+
+  src = fetchFromGitHub {
+    owner = "stumpwm";
+    repo = "stumpwm";
+    rev = "${finalAttrs.version}";
+    hash = "sha256-Ba2HcAmNcZvnqU0jpLTxsBe8L+4aHbO/oM4Bp/IYEC0=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    sbclWithPkgs
+    texinfo
+  ];
+
+  doCheck = true;
+
+  postConfigure = ''
+    export ASDF_OUTPUT_TRANSLATIONS=$(pwd):$(pwd)
+  '';
+
+  meta = {
+    description = "Tiling, keyboard driven window manager";
+    homepage = "https://stumpwm.github.io/";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "stumpwm";
+    teams = [ lib.teams.lisp ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a92df04ddae7..b076dcca9170 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10227,18 +10227,6 @@ with pkgs;
 
   inherit (ocaml-ng.ocamlPackages) stog;
 
-  stumpwm = callPackage ../applications/window-managers/stumpwm {
-    stdenv = stdenvNoCC;
-    sbcl = sbcl.withPackages (
-      ps: with ps; [
-        alexandria
-        cl-ppcre
-        clx
-        fiasco
-      ]
-    );
-  };
-
   stumpwm-unwrapped = sbcl.pkgs.stumpwm;
 
   sublime3Packages = recurseIntoAttrs (
