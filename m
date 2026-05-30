From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gup: move to by-name
Date: Sat, 30 May 2026 17:30:11 +0000
Message-ID: <526044.patch.a6c673559505@nixpkgs.nixlore.dev>
In-Reply-To: <526044@nixpkgs.nixlore.dev>
References: <526044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526044/commits/a6c673559505809e2a55a80f659cc57aa7662320
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/gup/package.nix               | 57 +++++++++++++++++++
 .../tools/build-managers/gup/default.nix      | 57 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 57 insertions(+), 59 deletions(-)
 create mode 100644 pkgs/by-name/gu/gup/package.nix
 delete mode 100644 pkgs/development/tools/build-managers/gup/default.nix

diff --git a/pkgs/by-name/gu/gup/package.nix b/pkgs/by-name/gu/gup/package.nix
new file mode 100644
index 000000000000..b9035d896d77
--- /dev/null
+++ b/pkgs/by-name/gu/gup/package.nix
@@ -0,0 +1,57 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  nix-update-source,
+  lib,
+  python3,
+  which,
+  runtimeShell,
+  pylint,
+}:
+stdenv.mkDerivation rec {
+  version = "0.9.2";
+  src = fetchFromGitHub {
+    hash = "sha256-bV5HauM0xmRI/9Pxp1cYLPLA8PbFvPER2y4mAMmgchs=";
+    owner = "timbertson";
+    repo = "gup";
+    rev = "version-${version}";
+  };
+  pname = "gup";
+  nativeBuildInputs = [
+    python3
+    which
+    pylint
+  ];
+  buildInputs = [ python3 ];
+  strictDeps = true;
+  buildPhase = "make python";
+  installPhase = ''
+    mkdir $out
+    cp -r python/bin $out/bin
+  '';
+  passthru.updateScript = [
+    runtimeShell
+    "-c"
+    ''
+      set -e
+      echo
+      cd ${toString ./.}
+      ${nix-update-source}/bin/nix-update-source \
+        --prompt version \
+        --replace-attr version \
+        --set owner timbertson \
+        --set repo gup \
+        --set type fetchFromGitHub \
+        --set rev 'version-{version}' \
+        --nix-literal rev 'version-''${version}'\
+        --modify-nix package.nix
+    ''
+  ];
+  meta = {
+    inherit (src.meta) homepage;
+    description = "Better make, inspired by djb's redo";
+    license = lib.licenses.lgpl2Plus;
+    maintainers = [ lib.maintainers.timbertson ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/development/tools/build-managers/gup/default.nix b/pkgs/development/tools/build-managers/gup/default.nix
deleted file mode 100644
index ca8c6a6a59fe..000000000000
--- a/pkgs/development/tools/build-managers/gup/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  stdenv,
-  fetchFromGitHub,
-  nix-update-source,
-  lib,
-  python3,
-  which,
-  runtimeShell,
-  pylint,
-}:
-stdenv.mkDerivation rec {
-  version = "0.9.2";
-  src = fetchFromGitHub {
-    hash = "sha256-bV5HauM0xmRI/9Pxp1cYLPLA8PbFvPER2y4mAMmgchs=";
-    owner = "timbertson";
-    repo = "gup";
-    rev = "version-${version}";
-  };
-  pname = "gup";
-  nativeBuildInputs = [
-    python3
-    which
-    pylint
-  ];
-  buildInputs = [ python3 ];
-  strictDeps = true;
-  buildPhase = "make python";
-  installPhase = ''
-    mkdir $out
-    cp -r python/bin $out/bin
-  '';
-  passthru.updateScript = [
-    runtimeShell
-    "-c"
-    ''
-      set -e
-      echo
-      cd ${toString ./.}
-      ${nix-update-source}/bin/nix-update-source \
-        --prompt version \
-        --replace-attr version \
-        --set owner timbertson \
-        --set repo gup \
-        --set type fetchFromGitHub \
-        --set rev 'version-{version}' \
-        --nix-literal rev 'version-''${version}'\
-        --modify-nix default.nix
-    ''
-  ];
-  meta = {
-    inherit (src.meta) homepage;
-    description = "Better make, inspired by djb's redo";
-    license = lib.licenses.lgpl2Plus;
-    maintainers = [ lib.maintainers.timbertson ];
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a7ccbe0f949d..917aa851711b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2396,8 +2396,6 @@ with pkgs;
 
   gruut-ipa = with python3.pkgs; toPythonApplication gruut-ipa;
 
-  gup = callPackage ../development/tools/build-managers/gup { };
-
   gvm-tools = with python3.pkgs; toPythonApplication gvm-tools;
 
   gzip = callPackage ../tools/compression/gzip { };
