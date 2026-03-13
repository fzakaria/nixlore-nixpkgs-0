From: "Stephen Huan" <stephen.huan@cgdct.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] backintime: 1.5.6 -> 1.6.1
Date: Fri, 13 Mar 2026 02:19:44 +0000
Message-ID: <499443.patch.6dcb0fc58aa6@nixpkgs.nixlore.dev>
In-Reply-To: <499443@nixpkgs.nixlore.dev>
References: <499443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499443/commits/6dcb0fc58aa6f62b385a95eb79411043a06829f1
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/backintime-common/package.nix | 25 +++++++++++++------
 pkgs/by-name/ba/backintime-qt/package.nix     |  7 +++++-
 2 files changed, 24 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ba/backintime-common/package.nix b/pkgs/by-name/ba/backintime-common/package.nix
index dea598c1c77a..28139d679359 100644
--- a/pkgs/by-name/ba/backintime-common/package.nix
+++ b/pkgs/by-name/ba/backintime-common/package.nix
@@ -13,6 +13,8 @@
   which,
   ps,
   gnugrep,
+  man,
+  asciidoctor,
 }:
 
 let
@@ -33,22 +35,27 @@ let
     encfs
   ];
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "backintime-common";
-  version = "1.5.6";
+  version = "1.6.1";
 
   src = fetchFromGitHub {
     owner = "bit-team";
     repo = "backintime";
-    rev = "v${version}";
-    sha256 = "sha256-y9uo/6R9OXK9hqUD0pCLJXF2B80lr2gXf6v8+Ca6u5M=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/33Lx62S/9RcqrfJumE6/o3KnAObBa3DcmuGkcOXIQE=";
   };
 
   nativeBuildInputs = [
     makeWrapper
     gettext
   ];
-  buildInputs = [ python' ];
+
+  buildInputs = [
+    python'
+    man
+    asciidoctor
+  ];
 
   installFlags = [ "DEST=$(out)" ];
 
@@ -56,9 +63,10 @@ stdenv.mkDerivation rec {
 
   preConfigure = ''
     patchShebangs --build updateversion.sh
+    patchShebangs --build doc/manpages/build_manpages.sh
     cd common
     substituteInPlace configure \
-      --replace-fail "/.." "" \
+      --replace-fail "/../etc" "/etc" \
       --replace-fail "share/backintime" "${python'.sitePackages}/backintime"
 
     substituteInPlace "backintime" "backintime-askpass" \
@@ -69,6 +77,9 @@ stdenv.mkDerivation rec {
       --replace-fail "'which'" "'${lib.getExe which}'" \
       --replace-fail "'ps'" "'${lib.getExe ps}'" \
       --replace-fail "'grep'" "'${lib.getExe gnugrep}'" \
+
+    substituteInPlace "bitlicense.py" \
+      --replace-fail "/usr/share/doc" "$out/share/doc" \
   '';
 
   dontAddPrefix = true;
@@ -91,4 +102,4 @@ stdenv.mkDerivation rec {
       done by taking snapshots of a specified set of directories.
     '';
   };
-}
+})
diff --git a/pkgs/by-name/ba/backintime-qt/package.nix b/pkgs/by-name/ba/backintime-qt/package.nix
index e0298467f411..0e1f484e0ace 100644
--- a/pkgs/by-name/ba/backintime-qt/package.nix
+++ b/pkgs/by-name/ba/backintime-qt/package.nix
@@ -9,6 +9,8 @@
   coreutils,
   util-linux,
   qt6,
+  man,
+  asciidoctor,
 }:
 
 let
@@ -37,6 +39,8 @@ stdenv.mkDerivation {
     backintime-common
     qt6.qtbase
     qt6.qtwayland
+    man
+    asciidoctor
   ];
 
   nativeBuildInputs = backintime-common.nativeBuildInputs or [ ] ++ [
@@ -47,9 +51,10 @@ stdenv.mkDerivation {
 
   preConfigure = ''
     patchShebangs --build updateversion.sh
+    patchShebangs --build doc/manpages/build_manpages.sh
     cd qt
     substituteInPlace qttools_path.py \
-      --replace "__file__, os.pardir, os.pardir" '"${backintime-common}/${python'.sitePackages}/backintime"'
+      --replace-fail "Path(__file__).parent.parent" '"${backintime-common}/${python'.sitePackages}/backintime"'
   '';
 
   preFixup = ''
