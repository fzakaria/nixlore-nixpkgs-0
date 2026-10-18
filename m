From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: use writableTmpDirAsHomeHook
Date: Sun, 18 Oct 2026 20:11:20 +0000
Message-ID: <575735.patch.6952a5b968c7@nixpkgs.nixlore.dev>
In-Reply-To: <575735@nixpkgs.nixlore.dev>
References: <575735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575735/commits/6952a5b968c7e440284732dcac54fca6a8a5d31b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ar/arc-theme/package.nix             |  7 ++-----
 pkgs/by-name/as/asm-lsp/package.nix               |  6 ++----
 pkgs/by-name/au/autokey/package.nix               |  6 ++----
 pkgs/by-name/ba/backblaze-b2/package.nix          |  6 ++----
 pkgs/by-name/ca/cargo-geiger/package.nix          |  5 ++---
 pkgs/by-name/ca/castero/package.nix               |  7 ++-----
 pkgs/by-name/ch/chawan/package.nix                |  6 ++----
 pkgs/by-name/ch/checkov/package.nix               |  6 ++----
 pkgs/by-name/ci/circup/package.nix                |  5 ++---
 pkgs/by-name/cr/credhub-cli/package.nix           |  5 ++---
 pkgs/by-name/da/dapr-cli/package.nix              |  5 ++---
 pkgs/by-name/de/devpi-client/package.nix          |  6 ++----
 pkgs/by-name/do/dooit/package.nix                 |  6 ++----
 pkgs/by-name/ev/everest-mons/package.nix          |  5 ++---
 pkgs/by-name/fl/flare-floss/package.nix           |  6 ++----
 pkgs/by-name/gg/ggh/package.nix                   |  6 ++----
 pkgs/by-name/gi/git-archive-all/package.nix       |  6 ++----
 pkgs/by-name/gl/globalping-cli/package.nix        |  5 ++---
 pkgs/by-name/gl/glooctl/package.nix               |  5 ++---
 pkgs/by-name/gn/gnome-calculator/package.nix      |  6 ++----
 pkgs/by-name/gt/gtg/package.nix                   |  6 ++----
 pkgs/by-name/hc/hcp/package.nix                   |  5 ++---
 pkgs/by-name/jr/jrnl/package.nix                  |  6 ++----
 pkgs/by-name/k8/k8sgpt/package.nix                |  5 ++---
 pkgs/by-name/kb/kbs2/package.nix                  |  5 ++---
 pkgs/by-name/kt/ktailctl/package.nix              |  7 ++-----
 pkgs/by-name/kt/ktunnel/package.nix               |  3 ++-
 pkgs/by-name/ku/kubevpn/package.nix               |  6 ++----
 pkgs/by-name/le/leet-helix/package.nix            |  6 ++----
 pkgs/by-name/lg/lgogdownloader/package.nix        |  9 +++++----
 pkgs/by-name/li/linkchecker/package.nix           |  7 ++-----
 pkgs/by-name/me/meerk40t/package.nix              |  6 ++----
 pkgs/by-name/mi/minigalaxy/package.nix            |  6 ++----
 pkgs/by-name/mi/mise/package.nix                  |  7 ++-----
 pkgs/by-name/mk/mktxp/package.nix                 |  7 ++-----
 pkgs/by-name/mo/mobroute/package.nix              |  5 ++---
 pkgs/by-name/mo/mozphab/package.nix               |  6 ++----
 pkgs/by-name/mp/mpd-sima/package.nix              |  5 ++---
 pkgs/by-name/ne/neovim-remote/package.nix         |  6 ++----
 pkgs/by-name/oa/oauth2l/package.nix               |  4 ++--
 pkgs/by-name/od/odin2/package.nix                 |  7 ++-----
 pkgs/by-name/op/openjk/package.nix                | 10 +++++-----
 pkgs/by-name/pa/packj/package.nix                 |  6 ++----
 pkgs/by-name/pa/pacu/package.nix                  |  5 ++---
 pkgs/by-name/pd/pdf-mcp/package.nix               |  6 ++----
 pkgs/by-name/pl/plumber/package.nix               |  6 ++----
 pkgs/by-name/pr/project-graph/package.nix         |  6 ++----
 pkgs/by-name/py/pywal16/package.nix               |  6 ++----
 pkgs/by-name/sc/scalingo/package.nix              |  5 ++---
 pkgs/by-name/si/silicon/package.nix               |  5 ++---
 pkgs/by-name/sp/spacetimedb/package.nix           |  6 ++----
 pkgs/by-name/sq/sqlcmd/package.nix                |  5 ++---
 pkgs/by-name/sq/sqlpkg-cli/package.nix            |  5 ++---
 pkgs/by-name/st/step-ca/package.nix               |  5 ++---
 pkgs/by-name/st/stump/package.nix                 |  6 ++----
 pkgs/by-name/su/substudy/package.nix              | 12 +++++-------
 pkgs/by-name/su/suitesparse-graphblas/package.nix |  6 ++----
 pkgs/by-name/sw/swaglyrics/package.nix            |  5 ++---
 pkgs/by-name/sw/swayr/package.nix                 |  5 ++---
 pkgs/by-name/sw/swayrbar/package.nix              |  5 ++---
 pkgs/by-name/tr/troubadix/package.nix             |  6 ++----
 pkgs/by-name/tw/twitch-cli/package.nix            |  5 ++---
 pkgs/by-name/vo/volatility3/package.nix           | 10 +++++-----
 pkgs/by-name/wa/wayle/package.nix                 |  5 ++---
 pkgs/by-name/wa/waymore/package.nix               |  5 ++---
 pkgs/by-name/wi/wizer/package.nix                 |  7 ++-----
 pkgs/by-name/za/zapzap/package.nix                |  6 ++----
 67 files changed, 146 insertions(+), 252 deletions(-)

diff --git a/pkgs/by-name/ar/arc-theme/package.nix b/pkgs/by-name/ar/arc-theme/package.nix
index 672933bd6fab..b8382bcee0e2 100644
--- a/pkgs/by-name/ar/arc-theme/package.nix
+++ b/pkgs/by-name/ar/arc-theme/package.nix
@@ -12,6 +12,7 @@
   cinnamon,
   gnome-shell,
   nix-update-script,
+  writableTmpDirAsHomeHook,
 }:
 
 stdenv.mkDerivation {
@@ -38,17 +39,13 @@ stdenv.mkDerivation {
     ninja
     python3
     sassc
+    writableTmpDirAsHomeHook
   ];
 
   postPatch = ''
     patchShebangs meson/install-file.py
   '';
 
-  preBuild = ''
-    # Shut up inkscape's warnings about creating profile directory
-    export HOME="$TMPDIR"
-  '';
-
   # Fontconfig error: Cannot load default config file: No such file: (null)
   env.FONTCONFIG_FILE = makeFontsConf { fontDirectories = [ ]; };
 
diff --git a/pkgs/by-name/as/asm-lsp/package.nix b/pkgs/by-name/as/asm-lsp/package.nix
index d65ad4b8a0bc..d0748e8159ea 100644
--- a/pkgs/by-name/as/asm-lsp/package.nix
+++ b/pkgs/by-name/as/asm-lsp/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   pkg-config,
   openssl,
+  writableTmpDirAsHomeHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -24,10 +25,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-D91n+sx8qwkn/rEWP5ftS/mhmRru43TmKZUyvAc47H0=";
 
-  # tests expect ~/.cache/asm-lsp to be writable
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
   meta = {
     description = "Language server for NASM/GAS/GO Assembly";
diff --git a/pkgs/by-name/au/autokey/package.nix b/pkgs/by-name/au/autokey/package.nix
index b734fc3c961d..fc69b06426c2 100644
--- a/pkgs/by-name/au/autokey/package.nix
+++ b/pkgs/by-name/au/autokey/package.nix
@@ -12,6 +12,7 @@
   xwd,
   zenity,
   wmctrl,
+  writableTmpDirAsHomeHook,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -53,6 +54,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     pyhamcrest
     pytestCheckHook
     pytest-cov-stub
+    writableTmpDirAsHomeHook
   ];
 
   disabledTestPaths = [
@@ -60,10 +62,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "tests/test_common.py"
   ];
 
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
-
   dependencies = with python3Packages; [
     dbus-python
     pyinotify
diff --git a/pkgs/by-name/ba/backblaze-b2/package.nix b/pkgs/by-name/ba/backblaze-b2/package.nix
index 524800226222..6275d26ac54b 100644
--- a/pkgs/by-name/ba/backblaze-b2/package.nix
+++ b/pkgs/by-name/ba/backblaze-b2/package.nix
@@ -7,6 +7,7 @@
   backblaze-b2,
   # executable is renamed to backblaze-b2 by default, to avoid collision with boost's 'b2'
   execName ? "backblaze-b2",
+  writableTmpDirAsHomeHook,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -55,12 +56,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
     pytestCheckHook
     pytest-xdist
     tenacity
+    writableTmpDirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   disabledTestPaths = [
     # Test requires network
     "test/integration/test_b2_command_line.py"
diff --git a/pkgs/by-name/ca/cargo-geiger/package.nix b/pkgs/by-name/ca/cargo-geiger/package.nix
index 62b5a3b23da4..152de6fc4e9c 100644
--- a/pkgs/by-name/ca/cargo-geiger/package.nix
+++ b/pkgs/by-name/ca/cargo-geiger/package.nix
@@ -11,6 +11,7 @@
   # testing
   testers,
   cargo-geiger,
+  writableTmpDirAsHomeHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -46,9 +47,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # curl-sys wants to run curl-config on darwin
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ curl.dev ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
   # skip tests with networking or other failures
   checkFlags = [
diff --git a/pkgs/by-name/ca/castero/package.nix b/pkgs/by-name/ca/castero/package.nix
index 288963cad6ce..611afa9e9669 100644
--- a/pkgs/by-name/ca/castero/package.nix
+++ b/pkgs/by-name/ca/castero/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   python3,
+  writableTmpDirAsHomeHook,
 }:
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
@@ -37,6 +38,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   nativeCheckInputs = with python3.pkgs; [
     pytestCheckHook
+    writableTmpDirAsHomeHook
   ];
 
   enabledTestPaths = [
@@ -62,11 +64,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     "castero"
   ];
 
-  # Resolve configuration tests, which access $HOME
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   # Satisfy the python-mpv dependency, which is mpv within NixOS
   postPatch = ''
     substituteInPlace setup.py --replace-fail "python-mpv" "mpv"
diff --git a/pkgs/by-name/ch/chawan/package.nix b/pkgs/by-name/ch/chawan/package.nix
index e25bf72f9c50..a1be427558da 100644
--- a/pkgs/by-name/ch/chawan/package.nix
+++ b/pkgs/by-name/ch/chawan/package.nix
@@ -10,6 +10,7 @@
   brotli,
   gitUpdater,
   versionCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -28,6 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     nim
     pkg-config
     brotli
+    writableTmpDirAsHomeHook
   ];
 
   buildInputs = [
@@ -35,10 +37,6 @@ stdenv.mkDerivation (finalAttrs: {
     libssh2
   ];
 
-  preBuild = ''
-    export HOME=$TMPDIR
-  '';
-
   buildFlags = [
     "all"
   ];
diff --git a/pkgs/by-name/ch/checkov/package.nix b/pkgs/by-name/ch/checkov/package.nix
index 2182e08bac01..e962572ef718 100644
--- a/pkgs/by-name/ch/checkov/package.nix
+++ b/pkgs/by-name/ch/checkov/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   python3,
+  writableTmpDirAsHomeHook,
 }:
 
 let
@@ -133,12 +134,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     pytest-xdist
     pytestCheckHook
     responses
+    writableTmpDirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d);
-  '';
-
   disabledTests = [
     # No API key available
     "api_key"
diff --git a/pkgs/by-name/ci/circup/package.nix b/pkgs/by-name/ci/circup/package.nix
index 1059c9c3e6ed..a5da7c57eb71 100644
--- a/pkgs/by-name/ci/circup/package.nix
+++ b/pkgs/by-name/ci/circup/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   python3,
+  writableTmpDirAsHomeHook,
 }:
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
@@ -33,9 +34,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   nativeCheckInputs = with python3.pkgs; [ pytestCheckHook ];
 
-  postBuild = ''
-    export HOME=$(mktemp -d);
-  '';
+  nativeBuildInputs = [ writableTmpDirAsHomeHook ];
 
   pythonImportsCheck = [ "circup" ];
 
diff --git a/pkgs/by-name/cr/credhub-cli/package.nix b/pkgs/by-name/cr/credhub-cli/package.nix
index f4f408225342..729b14fc6464 100644
--- a/pkgs/by-name/cr/credhub-cli/package.nix
+++ b/pkgs/by-name/cr/credhub-cli/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  writableTmpDirAsHomeHook,
 }:
 
 buildGoModule (finalAttrs: {
@@ -34,9 +35,7 @@ buildGoModule (finalAttrs: {
     ln -s $out/bin/credhub-cli $out/bin/credhub
   '';
 
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
   meta = {
     description = "Provides a command line interface to interact with CredHub servers";
diff --git a/pkgs/by-name/da/dapr-cli/package.nix b/pkgs/by-name/da/dapr-cli/package.nix
index a3d2a0760ed0..d2219adedc16 100644
--- a/pkgs/by-name/da/dapr-cli/package.nix
+++ b/pkgs/by-name/da/dapr-cli/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   installShellFiles,
   lib,
+  writableTmpDirAsHomeHook,
 }:
 
 buildGoModule (finalAttrs: {
@@ -24,9 +25,7 @@ buildGoModule (finalAttrs: {
 
   subPackages = [ "." ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
   ldflags = [
     "-X main.version=${finalAttrs.version}"
diff --git a/pkgs/by-name/de/devpi-client/package.nix b/pkgs/by-name/de/devpi-client/package.nix
index 2477609f238f..2b4b2e052dbd 100644
--- a/pkgs/by-name/de/devpi-client/package.nix
+++ b/pkgs/by-name/de/devpi-client/package.nix
@@ -6,6 +6,7 @@
   python3,
   fetchFromGitHub,
   nix-update-script,
+  writableTmpDirAsHomeHook,
 }:
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
@@ -43,6 +44,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   nativeCheckInputs = [
     devpi-server
     git
+    writableTmpDirAsHomeHook
   ]
   ++ (with python3.pkgs; [
     mercurial
@@ -56,10 +58,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     wheel
   ]);
 
-  preCheck = ''
-    export HOME=$(mktemp -d);
-  '';
-
   pytestFlags = [
     # --fast skips tests which try to start a devpi-server improperly
     "--fast"
diff --git a/pkgs/by-name/do/dooit/package.nix b/pkgs/by-name/do/dooit/package.nix
index af8c68f75b8b..7c65155ffc2c 100644
--- a/pkgs/by-name/do/dooit/package.nix
+++ b/pkgs/by-name/do/dooit/package.nix
@@ -6,6 +6,7 @@
   testers,
   nix-update-script,
   extraPackages ? [ ],
+  writableTmpDirAsHomeHook,
 }:
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "dooit";
@@ -41,10 +42,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     ]
     ++ extraPackages;
 
-  # /homeless-shelter
-  preBuild = ''
-    export HOME=$(mktemp -d)
-  '';
+  nativeBuildInputs = [ writableTmpDirAsHomeHook ];
 
   nativeCheckInputs = with python3.pkgs; [
     pytestCheckHook
diff --git a/pkgs/by-name/ev/everest-mons/package.nix b/pkgs/by-name/ev/everest-mons/package.nix
index d4f55221e990..ca2a8229de76 100644
--- a/pkgs/by-name/ev/everest-mons/package.nix
+++ b/pkgs/by-name/ev/everest-mons/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchPypi,
   python3Packages,
+  writableTmpDirAsHomeHook,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -33,10 +34,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pythonImportsCheck = [ "mons" ];
   nativeCheckInputs = with python3Packages; [
     pytestCheckHook
+    writableTmpDirAsHomeHook
   ];
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
 
   meta = {
     homepage = "https://mons.coloursofnoise.ca/";
diff --git a/pkgs/by-name/fl/flare-floss/package.nix b/pkgs/by-name/fl/flare-floss/package.nix
index 3477b0506a4c..45ffb81811ec 100644
--- a/pkgs/by-name/fl/flare-floss/package.nix
+++ b/pkgs/by-name/fl/flare-floss/package.nix
@@ -2,6 +2,7 @@
   lib,
   python3,
   fetchFromGitHub,
+  writableTmpDirAsHomeHook,
 }:
 
 python3.pkgs.buildPythonPackage rec {
@@ -50,6 +51,7 @@ python3.pkgs.buildPythonPackage rec {
     pytest-sugar
     pytestCheckHook
     pyyaml
+    writableTmpDirAsHomeHook
   ];
 
   postInstall = ''
@@ -57,10 +59,6 @@ python3.pkgs.buildPythonPackage rec {
     cp -r floss/sigs $out/share/flare-floss/
   '';
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   meta = {
     description = "Automatically extract obfuscated strings from malware";
     homepage = "https://github.com/mandiant/flare-floss";
diff --git a/pkgs/by-name/gg/ggh/package.nix b/pkgs/by-name/gg/ggh/package.nix
index 425234cb679e..4e9a55b47483 100644
--- a/pkgs/by-name/gg/ggh/package.nix
+++ b/pkgs/by-name/gg/ggh/package.nix
@@ -3,6 +3,7 @@
   buildGoModule,
   fetchFromGitHub,
   nix-update-script,
+  writableTmpDirAsHomeHook,
 }:
 
 buildGoModule (finalAttrs: {
@@ -24,10 +25,7 @@ buildGoModule (finalAttrs: {
     "-X main.version=v${finalAttrs.version}"
   ];
 
-  # Test requires a HOME dir
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
   passthru.updateScript = nix-update-script { };
 
diff --git a/pkgs/by-name/gi/git-archive-all/package.nix b/pkgs/by-name/gi/git-archive-all/package.nix
index 6cff8cfdabd4..76129ddf7eab 100644
--- a/pkgs/by-name/gi/git-archive-all/package.nix
+++ b/pkgs/by-name/gi/git-archive-all/package.nix
@@ -3,6 +3,7 @@
   python3Packages,
   fetchFromGitHub,
   git,
+  writableTmpDirAsHomeHook,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -37,6 +38,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   nativeCheckInputs = [
     git
+    writableTmpDirAsHomeHook
   ];
 
   checkInputs = with python3Packages; [
@@ -47,10 +49,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   disabledTests = [ "pycodestyle" ];
 
-  preCheck = ''
-    export HOME="$(mktemp -d)"
-  '';
-
   meta = {
     description = "Archive a repository with all its submodules";
     longDescription = ''
diff --git a/pkgs/by-name/gl/globalping-cli/package.nix b/pkgs/by-name/gl/globalping-cli/package.nix
index 412b66b380ce..29086f5d09fb 100644
--- a/pkgs/by-name/gl/globalping-cli/package.nix
+++ b/pkgs/by-name/gl/globalping-cli/package.nix
@@ -5,6 +5,7 @@
   stdenv,
   installShellFiles,
   nix-update-script,
+  writableTmpDirAsHomeHook,
 }:
 
 buildGoModule (finalAttrs: {
@@ -30,9 +31,7 @@ buildGoModule (finalAttrs: {
     "-X main.version=${finalAttrs.version}"
   ];
 
-  preCheck = ''
-    export HOME="$TMPDIR"
-  '';
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
   checkFlags =
     let
diff --git a/pkgs/by-name/gl/glooctl/package.nix b/pkgs/by-name/gl/glooctl/package.nix
index bef29f4d8d5e..3fa34ebad8f1 100644
--- a/pkgs/by-name/gl/glooctl/package.nix
+++ b/pkgs/by-name/gl/glooctl/package.nix
@@ -4,6 +4,7 @@
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
+  writableTmpDirAsHomeHook,
 }:
 
 buildGoModule (finalAttrs: {
@@ -28,9 +29,7 @@ buildGoModule (finalAttrs: {
     "-X github.com/solo-io/gloo/pkg/version.Version=${finalAttrs.version}"
   ];
 
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
   postInstall = ''
     mv $out/bin/cmd $out/bin/glooctl
diff --git a/pkgs/by-name/gn/gnome-calculator/package.nix b/pkgs/by-name/gn/gnome-calculator/package.nix
index e896adf76eed..03f314128260 100644
--- a/pkgs/by-name/gn/gnome-calculator/package.nix
+++ b/pkgs/by-name/gn/gnome-calculator/package.nix
@@ -25,6 +25,7 @@
   libadwaita,
   gsettings-desktop-schemas,
   libgee,
+  writableTmpDirAsHomeHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -73,10 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
-  preCheck = ''
-    # Currency conversion test tries to store currency data in $HOME/.cache.
-    export HOME=$TMPDIR
-  '';
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
   passthru = {
     updateScript = gnome.updateScript {
diff --git a/pkgs/by-name/gt/gtg/package.nix b/pkgs/by-name/gt/gtg/package.nix
index 42cff6a4fc98..850e6f93a876 100644
--- a/pkgs/by-name/gt/gtg/package.nix
+++ b/pkgs/by-name/gt/gtg/package.nix
@@ -16,6 +16,7 @@
   libsecret,
   gobject-introspection,
   xvfb-run,
+  writableTmpDirAsHomeHook,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -44,6 +45,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     gettext
     wrapGAppsHook3
     gobject-introspection
+    writableTmpDirAsHomeHook
   ];
 
   buildInputs = [
@@ -71,10 +73,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     pytest
   ];
 
-  preBuild = ''
-    export HOME="$TMP"
-  '';
-
   pyproject = false;
 
   checkPhase = "xvfb-run pytest ../tests/";
diff --git a/pkgs/by-name/hc/hcp/package.nix b/pkgs/by-name/hc/hcp/package.nix
index dc1793f45ba3..335ca6b9feb4 100644
--- a/pkgs/by-name/hc/hcp/package.nix
+++ b/pkgs/by-name/hc/hcp/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   nix-update-script,
   hcp,
+  writableTmpDirAsHomeHook,
 }:
 
 buildGoModule rec {
@@ -19,9 +20,7 @@ buildGoModule rec {
 
   vendorHash = "sha256-oRutfFkFgjF19WEfwjNDbBu5mhFGh1tsgKeTsP5rA3M=";
 
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
   passthru.updateScript = nix-update-script { };
 
diff --git a/pkgs/by-name/jr/jrnl/package.nix b/pkgs/by-name/jr/jrnl/package.nix
index 02007ad3e9eb..b03c4ddc62a9 100644
--- a/pkgs/by-name/jr/jrnl/package.nix
+++ b/pkgs/by-name/jr/jrnl/package.nix
@@ -4,6 +4,7 @@
   python3,
   testers,
   jrnl,
+  writableTmpDirAsHomeHook,
 }:
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
@@ -52,12 +53,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     pytest-xdist
     (pytestCheckHook.override { pytest = pytest_7; })
     toml
+    writableTmpDirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d);
-  '';
-
   pythonImportsCheck = [ "jrnl" ];
 
   passthru.tests.version = testers.testVersion {
diff --git a/pkgs/by-name/k8/k8sgpt/package.nix b/pkgs/by-name/k8/k8sgpt/package.nix
index 8a3a10e10af9..f6a9c9d4cf1c 100644
--- a/pkgs/by-name/k8/k8sgpt/package.nix
+++ b/pkgs/by-name/k8/k8sgpt/package.nix
@@ -4,6 +4,7 @@
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
+  writableTmpDirAsHomeHook,
 }:
 
 buildGoModule (finalAttrs: {
@@ -26,9 +27,7 @@ buildGoModule (finalAttrs: {
   # https://nixos.org/manual/nixpkgs/stable/#var-go-CGO_ENABLED
   env.CGO_ENABLED = 0;
 
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
   # https://nixos.org/manual/nixpkgs/stable/#ssec-skip-go-tests
   ldflags = [
diff --git a/pkgs/by-name/kb/kbs2/package.nix b/pkgs/by-name/kb/kbs2/package.nix
index 162185cdf344..bd19aa42835b 100644
--- a/pkgs/by-name/kb/kbs2/package.nix
+++ b/pkgs/by-name/kb/kbs2/package.nix
@@ -6,6 +6,7 @@
   installShellFiles,
   python3,
   libxcb,
+  writableTmpDirAsHomeHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -25,9 +26,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ libxcb ];
 
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
   checkFlags = [
     "--skip=kbs2::config::tests::test_find_config_dir"
diff --git a/pkgs/by-name/kt/ktailctl/package.nix b/pkgs/by-name/kt/ktailctl/package.nix
index 6ff81955c950..ad3335192dcf 100644
--- a/pkgs/by-name/kt/ktailctl/package.nix
+++ b/pkgs/by-name/kt/ktailctl/package.nix
@@ -8,6 +8,7 @@
   nlohmann_json,
   stdenv,
   kdePackages,
+  writableTmpDirAsHomeHook,
 }:
 
 let
@@ -36,11 +37,6 @@ stdenv.mkDerivation {
     cp -r --reflink=auto ${goDeps} src/tailscale/wrapper/vendor
   '';
 
-  # needed for go build to work
-  preBuild = ''
-    export HOME=$TMPDIR
-  '';
-
   cmakeFlags = [
     # actually just disables Go vendoring updates
     "-DKTAILCTL_FLATPAK_BUILD=ON"
@@ -52,6 +48,7 @@ stdenv.mkDerivation {
     git
     go_1_27
     wrapQtAppsHook
+    writableTmpDirAsHomeHook
   ];
 
   buildInputs = with kdePackages; [
diff --git a/pkgs/by-name/kt/ktunnel/package.nix b/pkgs/by-name/kt/ktunnel/package.nix
index 1edd3646c04a..e1500969fd2b 100644
--- a/pkgs/by-name/kt/ktunnel/package.nix
+++ b/pkgs/by-name/kt/ktunnel/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  writableTmpDirAsHomeHook,
 }:
 let
   version = "2.0.2";
@@ -24,7 +25,7 @@ buildGoModule {
 
   vendorHash = "sha256-9RT5NtsuhFGXHYoP9YFrNfQQlbeu1DB7gDkKgTn5z7g=";
 
-  preCheck = "export HOME=$(mktemp -d)";
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
   # # TODO investigate why some tests are failing
   doCheck = false;
diff --git a/pkgs/by-name/ku/kubevpn/package.nix b/pkgs/by-name/ku/kubevpn/package.nix
index 0c9e582d1962..e30df83ce444 100644
--- a/pkgs/by-name/ku/kubevpn/package.nix
+++ b/pkgs/by-name/ku/kubevpn/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   go,
   versionCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 buildGoModule (finalAttrs: {
@@ -29,10 +30,7 @@ buildGoModule (finalAttrs: {
     "-X github.com/wencaiwulue/kubevpn/v2/cmd/kubevpn/cmds.OsArch=${go.GOOS}/${go.GOARCH}"
   ];
 
-  # Resolve configuration tests, which access $HOME
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
   checkFlags =
     let
diff --git a/pkgs/by-name/le/leet-helix/package.nix b/pkgs/by-name/le/leet-helix/package.nix
index 7caa410f0286..22bb78603d40 100644
--- a/pkgs/by-name/le/leet-helix/package.nix
+++ b/pkgs/by-name/le/leet-helix/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   python3Packages,
   nix-update-script,
+  writableTmpDirAsHomeHook,
 }:
 
 python3Packages.buildPythonApplication {
@@ -27,10 +28,7 @@ python3Packages.buildPythonApplication {
 
   build-system = [ python3Packages.hatchling ];
 
-  # necessary for tests which require a writable home
-  preBuild = ''
-    export HOME=$(mktemp -d)
-  '';
+  nativeBuildInputs = [ writableTmpDirAsHomeHook ];
 
   doCheck = true;
 
diff --git a/pkgs/by-name/lg/lgogdownloader/package.nix b/pkgs/by-name/lg/lgogdownloader/package.nix
index 02493f0258f0..0a1ba6ce162d 100644
--- a/pkgs/by-name/lg/lgogdownloader/package.nix
+++ b/pkgs/by-name/lg/lgogdownloader/package.nix
@@ -14,6 +14,7 @@
   tinyxml-2,
   versionCheckHook,
   zlib,
+  writableTmpDirAsHomeHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -47,10 +48,10 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   doInstallCheck = true;
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  preVersionCheck = ''
-    export HOME=$TMPDIR
-  '';
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
   versionCheckKeepEnvironment = [ "HOME" ];
 
   passthru.updateScript = nix-update-script { };
diff --git a/pkgs/by-name/li/linkchecker/package.nix b/pkgs/by-name/li/linkchecker/package.nix
index 1ee50f6a809f..d6e6586999fc 100644
--- a/pkgs/by-name/li/linkchecker/package.nix
+++ b/pkgs/by-name/li/linkchecker/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   gettext,
   pdfSupport ? true,
+  writableTmpDirAsHomeHook,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -41,13 +42,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
     parameterized
     pytestCheckHook
     pyftpdlib
+    writableTmpDirAsHomeHook
   ];
 
-  # Needed for tests to be able to create a ~/.local/share/linkchecker/plugins directory
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   disabledTests = [
     "test_timeit2" # flakey, and depends sleep being precise to the milisecond
   ];
diff --git a/pkgs/by-name/me/meerk40t/package.nix b/pkgs/by-name/me/meerk40t/package.nix
index 015f8f9b5c74..381179bdda36 100644
--- a/pkgs/by-name/me/meerk40t/package.nix
+++ b/pkgs/by-name/me/meerk40t/package.nix
@@ -5,6 +5,7 @@
   python3Packages,
   gtk3,
   wrapGAppsHook3,
+  writableTmpDirAsHomeHook,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -69,12 +70,9 @@ python3Packages.buildPythonApplication rec {
 
   nativeCheckInputs = with python3Packages; [
     unittestCheckHook
+    writableTmpDirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
-
   meta = {
     changelog = "https://github.com/meerk40t/meerk40t/releases/tag/${src.tag}";
     description = "MeerK40t LaserCutter Software";
diff --git a/pkgs/by-name/mi/minigalaxy/package.nix b/pkgs/by-name/mi/minigalaxy/package.nix
index 24d683eb8888..6d982498857f 100644
--- a/pkgs/by-name/mi/minigalaxy/package.nix
+++ b/pkgs/by-name/mi/minigalaxy/package.nix
@@ -15,6 +15,7 @@
   webkitgtk_4_1,
   wrapGAppsHook3,
   xdg-utils,
+  writableTmpDirAsHomeHook,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -60,12 +61,9 @@ python3Packages.buildPythonApplication rec {
     glibcLocales
     pytestCheckHook
     simplejson
+    writableTmpDirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   dontWrapGApps = true;
 
   preFixup = ''
diff --git a/pkgs/by-name/mi/mise/package.nix b/pkgs/by-name/mi/mise/package.nix
index 8d4a298d7378..0f5fddaca258 100644
--- a/pkgs/by-name/mi/mise/package.nix
+++ b/pkgs/by-name/mi/mise/package.nix
@@ -19,6 +19,7 @@
   testers,
   runCommand,
   jq,
+  writableTmpDirAsHomeHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -81,6 +82,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     git
     python3
     rustPlatform.bindgenHook
+    writableTmpDirAsHomeHook
   ];
 
   env = {
@@ -145,11 +147,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "system_install::tests::archive_boundary"
   ];
 
-  # mise-util's own tests keep their caches under the real $HOME
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   # every test process resets the same fixed $HOME/cwd
   dontUseCargoParallelTests = true;
 
diff --git a/pkgs/by-name/mk/mktxp/package.nix b/pkgs/by-name/mk/mktxp/package.nix
index ad6bcec08694..2c57e877643d 100644
--- a/pkgs/by-name/mk/mktxp/package.nix
+++ b/pkgs/by-name/mk/mktxp/package.nix
@@ -2,6 +2,7 @@
   lib,
   python3Packages,
   fetchFromGitHub,
+  writableTmpDirAsHomeHook,
 }:
 let
   version = "2.1.0";
@@ -35,13 +36,9 @@ python3Packages.buildPythonApplication {
   nativeCheckInputs = with python3Packages; [
     pytestCheckHook
     pytest-mock
+    writableTmpDirAsHomeHook
   ];
 
-  # tests create the mktxp config under $HOME
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   pythonImportsCheck = [ "mktxp" ];
 
   meta = {
diff --git a/pkgs/by-name/mo/mobroute/package.nix b/pkgs/by-name/mo/mobroute/package.nix
index c9a192e7b8d2..a2ae4e7a86f6 100644
--- a/pkgs/by-name/mo/mobroute/package.nix
+++ b/pkgs/by-name/mo/mobroute/package.nix
@@ -4,6 +4,7 @@
   fetchFromSourcehut,
   sqlite,
   stdenv,
+  writableTmpDirAsHomeHook,
 }:
 
 buildGoModule (finalAttrs: {
@@ -24,9 +25,7 @@ buildGoModule (finalAttrs: {
     "sqlite_math_functions"
   ];
 
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
   postInstall = ''
     mv $out/bin/{cli,mobroute}
diff --git a/pkgs/by-name/mo/mozphab/package.nix b/pkgs/by-name/mo/mozphab/package.nix
index 45d4f9307543..5db2619b9429 100644
--- a/pkgs/by-name/mo/mozphab/package.nix
+++ b/pkgs/by-name/mo/mozphab/package.nix
@@ -7,6 +7,7 @@
   git,
   mercurial,
   patch,
+  writableTmpDirAsHomeHook,
 }:
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
@@ -42,6 +43,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     git
     mercurial
     patch
+    writableTmpDirAsHomeHook
   ]
   ++ (with python3.pkgs; [
     callee
@@ -51,10 +53,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     pytestCheckHook
   ]);
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   disabledTests = [
     # AttributeError: 'called_once' is not a valid assertion.
     "test_commit"
diff --git a/pkgs/by-name/mp/mpd-sima/package.nix b/pkgs/by-name/mp/mpd-sima/package.nix
index e1c87a2f85fa..5ada30334523 100644
--- a/pkgs/by-name/mp/mpd-sima/package.nix
+++ b/pkgs/by-name/mp/mpd-sima/package.nix
@@ -4,6 +4,7 @@
   python3Packages,
   sphinxHook,
   nix-update-script,
+  writableTmpDirAsHomeHook,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -36,9 +37,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   doCheck = true;
 
-  preCheck = ''
-    export HOME="$(mktemp -d)"
-  '';
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
   passthru.updateScript = nix-update-script { };
 
diff --git a/pkgs/by-name/ne/neovim-remote/package.nix b/pkgs/by-name/ne/neovim-remote/package.nix
index da9599188336..c54ec1f06d2e 100644
--- a/pkgs/by-name/ne/neovim-remote/package.nix
+++ b/pkgs/by-name/ne/neovim-remote/package.nix
@@ -5,6 +5,7 @@
   python3,
   neovim,
   fetchpatch,
+  writableTmpDirAsHomeHook,
 }:
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
@@ -41,14 +42,11 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   nativeCheckInputs = [
     neovim
     python3.pkgs.pytestCheckHook
+    writableTmpDirAsHomeHook
   ];
 
   doCheck = !stdenv.hostPlatform.isDarwin;
 
-  preCheck = ''
-    export HOME="$(mktemp -d)"
-  '';
-
   pythonImportsCheck = [ "nvr" ];
 
   meta = {
diff --git a/pkgs/by-name/oa/oauth2l/package.nix b/pkgs/by-name/oa/oauth2l/package.nix
index 61300fb377b2..abe8a06bb6a7 100644
--- a/pkgs/by-name/oa/oauth2l/package.nix
+++ b/pkgs/by-name/oa/oauth2l/package.nix
@@ -3,6 +3,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  writableTmpDirAsHomeHook,
 }:
 
 buildGoModule (finalAttrs: {
@@ -23,8 +24,7 @@ buildGoModule (finalAttrs: {
     "-w"
   ];
 
-  # Fix tests by preventing them from writing to /homeless-shelter.
-  preCheck = "export HOME=$(mktemp -d)";
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
   # tests fail on linux for some reason
   doCheck = stdenv.hostPlatform.isDarwin;
diff --git a/pkgs/by-name/od/odin2/package.nix b/pkgs/by-name/od/odin2/package.nix
index 530b85768dec..a93802cd7eec 100644
--- a/pkgs/by-name/od/odin2/package.nix
+++ b/pkgs/by-name/od/odin2/package.nix
@@ -18,6 +18,7 @@
   copyDesktopItems,
   makeDesktopItem,
   nix-update-script,
+  writableTmpDirAsHomeHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -36,6 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     pkg-config
     copyDesktopItems
+    writableTmpDirAsHomeHook
   ];
 
   buildInputs = [
@@ -60,11 +62,6 @@ stdenv.mkDerivation (finalAttrs: {
     "-lXrandr"
   ];
 
-  # JUCE wants to write to $HOME/.{lv2,vst3}
-  preConfigure = ''
-    export HOME="$TMPDIR"
-  '';
-
   cmakeFlags = [
     "-DCMAKE_AR=${gcc-unwrapped}/bin/gcc-ar"
     "-DCMAKE_RANLIB=${gcc-unwrapped}/bin/gcc-ranlib"
diff --git a/pkgs/by-name/op/openjk/package.nix b/pkgs/by-name/op/openjk/package.nix
index ff45540f99a8..8f0a625cd4b9 100644
--- a/pkgs/by-name/op/openjk/package.nix
+++ b/pkgs/by-name/op/openjk/package.nix
@@ -14,6 +14,7 @@
   unstableGitUpdater,
   versionCheckHook,
   zlib,
+  writableTmpDirAsHomeHook,
 }:
 
 let
@@ -144,15 +145,14 @@ stdenv.mkDerivation (finalAttrs: {
       throw "unsupported system";
 
   doInstallCheck = true;
-  nativeInstallCheckInputs = [ versionCheckHook ];
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
   versionCheckProgram = "${placeholder "out"}/bin/openjkded";
   versionCheckProgramArg = "+quit";
   versionCheckKeepEnvironment = [ "HOME" ];
 
-  preVersionCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
     for app in openjk openjk_sp openjo_sp; do
       pushd $out/Applications/$app.app/Contents/Frameworks/
diff --git a/pkgs/by-name/pa/packj/package.nix b/pkgs/by-name/pa/packj/package.nix
index ae188253b81b..710d5ca69bd5 100644
--- a/pkgs/by-name/pa/packj/package.nix
+++ b/pkgs/by-name/pa/packj/package.nix
@@ -2,6 +2,7 @@
   lib,
   python3,
   fetchFromGitHub,
+  writableTmpDirAsHomeHook,
 }:
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
@@ -16,13 +17,10 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     hash = "sha256-OWcJE2Gtjgoj9bCGZcHDfAFLWRP4wdENeJAnILMdUXY=";
   };
 
-  preBuild = ''
-    export HOME=$(mktemp -d)
-  '';
-
   nativeBuildInputs = with python3.pkgs; [
     setuptools
     wheel
+    writableTmpDirAsHomeHook
   ];
 
   propagatedBuildInputs = with python3.pkgs; [
diff --git a/pkgs/by-name/pa/pacu/package.nix b/pkgs/by-name/pa/pacu/package.nix
index eb3d5cbaa63f..2d924bf753ae 100644
--- a/pkgs/by-name/pa/pacu/package.nix
+++ b/pkgs/by-name/pa/pacu/package.nix
@@ -3,6 +3,7 @@
   awscli,
   fetchFromGitHub,
   python3,
+  writableTmpDirAsHomeHook,
 }:
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
@@ -55,9 +56,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     pytestCheckHook
   ];
 
-  postBuild = ''
-    export HOME=$(mktemp -d)
-  '';
+  nativeBuildInputs = [ writableTmpDirAsHomeHook ];
 
   pythonImportsCheck = [ "pacu" ];
 
diff --git a/pkgs/by-name/pd/pdf-mcp/package.nix b/pkgs/by-name/pd/pdf-mcp/package.nix
index 676db4120888..7c65c6f2044c 100644
--- a/pkgs/by-name/pd/pdf-mcp/package.nix
+++ b/pkgs/by-name/pd/pdf-mcp/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   python3Packages,
   tesseract,
+  writableTmpDirAsHomeHook,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -52,6 +53,7 @@ python3Packages.buildPythonApplication rec {
 
   nativeCheckInputs = [
     tesseract
+    writableTmpDirAsHomeHook
   ]
   ++ (with python3Packages; [
     pytestCheckHook
@@ -59,10 +61,6 @@ python3Packages.buildPythonApplication rec {
     pillow
   ]);
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   # needs LLM API
   disabledTestPaths = [
     "tests/test_eval_coherence.py"
diff --git a/pkgs/by-name/pl/plumber/package.nix b/pkgs/by-name/pl/plumber/package.nix
index 32273789aedb..8f5d43530c7f 100644
--- a/pkgs/by-name/pl/plumber/package.nix
+++ b/pkgs/by-name/pl/plumber/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  writableTmpDirAsHomeHook,
 }:
 
 buildGoModule (finalAttrs: {
@@ -17,10 +18,7 @@ buildGoModule (finalAttrs: {
 
   vendorHash = null;
 
-  # connection tests create a config file in user home directory
-  preCheck = ''
-    export HOME="$(mktemp -d)"
-  '';
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
   subPackages = [ "." ];
 
diff --git a/pkgs/by-name/pr/project-graph/package.nix b/pkgs/by-name/pr/project-graph/package.nix
index b478e223bec3..5d524c34ab55 100644
--- a/pkgs/by-name/pr/project-graph/package.nix
+++ b/pkgs/by-name/pr/project-graph/package.nix
@@ -19,6 +19,7 @@
   libGL,
   gst_all_1,
   qt6,
+  writableTmpDirAsHomeHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -58,10 +59,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     fi
   '';
 
-  preConfigure = ''
-    export HOME="$TMPDIR"
-  '';
-
   preBuild = ''
     export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE $(pkg-config --cflags Qt6WebEngineWidgets)"
     pnpm run build
@@ -75,6 +72,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pkg-config
     jq
     wrapGAppsHook4
+    writableTmpDirAsHomeHook
   ];
 
   dontWrapQtApps = true;
diff --git a/pkgs/by-name/py/pywal16/package.nix b/pkgs/by-name/py/pywal16/package.nix
index c476be488dda..cdd1a525def9 100644
--- a/pkgs/by-name/py/pywal16/package.nix
+++ b/pkgs/by-name/py/pywal16/package.nix
@@ -13,6 +13,7 @@
   withFastColorthief ? false,
   withHaishoku ? false,
   withModernColorthief ? false,
+  writableTmpDirAsHomeHook,
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -41,6 +42,7 @@ python3.pkgs.buildPythonApplication rec {
   nativeCheckInputs = [
     python3.pkgs.pytestCheckHook
     imagemagick
+    writableTmpDirAsHomeHook
   ];
 
   makeWrapperArgs = [
@@ -51,10 +53,6 @@ python3.pkgs.buildPythonApplication rec {
     installManPage data/man/man1/wal.1
   '';
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   pythonImportsCheck = [ "pywal" ];
 
   optional-dependencies = with python3.pkgs; {
diff --git a/pkgs/by-name/sc/scalingo/package.nix b/pkgs/by-name/sc/scalingo/package.nix
index 9796e9d0bbb8..41e8a035905b 100644
--- a/pkgs/by-name/sc/scalingo/package.nix
+++ b/pkgs/by-name/sc/scalingo/package.nix
@@ -3,6 +3,7 @@
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
+  writableTmpDirAsHomeHook,
 }:
 
 buildGoModule rec {
@@ -18,9 +19,7 @@ buildGoModule rec {
 
   vendorHash = null;
 
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
   nativeBuildInputs = [ installShellFiles ];
   postInstall = ''
diff --git a/pkgs/by-name/si/silicon/package.nix b/pkgs/by-name/si/silicon/package.nix
index 2e1619ea63ed..033496557f3f 100644
--- a/pkgs/by-name/si/silicon/package.nix
+++ b/pkgs/by-name/si/silicon/package.nix
@@ -14,6 +14,7 @@
   fira-code,
   fontconfig,
   harfbuzz,
+  writableTmpDirAsHomeHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -54,9 +55,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ python3 ];
 
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
   meta = {
     description = "Create beautiful image of your source code";
diff --git a/pkgs/by-name/sp/spacetimedb/package.nix b/pkgs/by-name/sp/spacetimedb/package.nix
index 52809cd00258..f04c6ce18c70 100644
--- a/pkgs/by-name/sp/spacetimedb/package.nix
+++ b/pkgs/by-name/sp/spacetimedb/package.nix
@@ -12,6 +12,7 @@
     inherit (callPackage ./fetchers.nix { }) fetchLibrustyV8;
   },
   nix-update-script,
+  writableTmpDirAsHomeHook,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "spacetimedb";
@@ -38,10 +39,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoBuildFlags = [ "-p spacetimedb-standalone -p spacetimedb-cli" ];
 
-  preCheck = ''
-    # server tests require home dir
-    export HOME=$(mktemp -d)
-  '';
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
   checkFlags = [
     # require wasm32-unknown-unknown target
diff --git a/pkgs/by-name/sq/sqlcmd/package.nix b/pkgs/by-name/sq/sqlcmd/package.nix
index 4e596dec3af8..81b4a0930751 100644
--- a/pkgs/by-name/sq/sqlcmd/package.nix
+++ b/pkgs/by-name/sq/sqlcmd/package.nix
@@ -5,6 +5,7 @@
   lib,
   sqlcmd,
   testers,
+  writableTmpDirAsHomeHook,
 }:
 
 buildGoModule (finalAttrs: {
@@ -31,9 +32,7 @@ buildGoModule (finalAttrs: {
 
   nativeBuildInputs = [ installShellFiles ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
   postInstall = ''
     mv $out/bin/modern $out/bin/sqlcmd
diff --git a/pkgs/by-name/sq/sqlpkg-cli/package.nix b/pkgs/by-name/sq/sqlpkg-cli/package.nix
index 6453c513a6db..bf15e55cfa52 100644
--- a/pkgs/by-name/sq/sqlpkg-cli/package.nix
+++ b/pkgs/by-name/sq/sqlpkg-cli/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  writableTmpDirAsHomeHook,
 }:
 
 buildGoModule (finalAttrs: {
@@ -26,9 +27,7 @@ buildGoModule (finalAttrs: {
     mv -v $out/bin/cli $out/bin/sqlpkg
   '';
 
-  preCheck = ''
-    export HOME="$TMP"
-  '';
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
   meta = {
     description = "SQLite package manager";
diff --git a/pkgs/by-name/st/step-ca/package.nix b/pkgs/by-name/st/step-ca/package.nix
index da7bd7a53977..791ae675f1b6 100644
--- a/pkgs/by-name/st/step-ca/package.nix
+++ b/pkgs/by-name/st/step-ca/package.nix
@@ -9,6 +9,7 @@
   pkg-config,
   hsmSupport ? true,
   nixosTests,
+  writableTmpDirAsHomeHook,
 }:
 
 buildGoModule rec {
@@ -50,9 +51,7 @@ buildGoModule rec {
     install -Dm444 -t $out/lib/systemd/system systemd/step-ca.service
   '';
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
   # Tests start http servers which need to bind to local addresses:
   # panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted
diff --git a/pkgs/by-name/st/stump/package.nix b/pkgs/by-name/st/stump/package.nix
index c0c62a92b6ea..7b66333b6048 100644
--- a/pkgs/by-name/st/stump/package.nix
+++ b/pkgs/by-name/st/stump/package.nix
@@ -17,6 +17,7 @@
   pkg-config,
   makeWrapper,
   nix-update-script,
+  writableTmpDirAsHomeHook,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stump";
@@ -78,6 +79,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeCheckInputs = [
     cacert
+    writableTmpDirAsHomeHook
   ];
 
   buildInputs = [
@@ -88,10 +90,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     webkitgtk_4_1
   ];
 
-  preCheck = ''
-    export HOME=$TMP
-  '';
-
   postInstall = ''
     wrapProgram $out/bin/stump_server \
       --set-default STUMP_CONFIG_DIR /var/lib/stump/config \
diff --git a/pkgs/by-name/su/substudy/package.nix b/pkgs/by-name/su/substudy/package.nix
index 5171ce570fd6..62f88456c03b 100644
--- a/pkgs/by-name/su/substudy/package.nix
+++ b/pkgs/by-name/su/substudy/package.nix
@@ -5,6 +5,7 @@
 
   ffmpeg,
   makeWrapper,
+  writableTmpDirAsHomeHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -22,7 +23,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ makeWrapper ];
 
-  nativeCheckInputs = [ ffmpeg ];
+  nativeCheckInputs = [
+    ffmpeg
+    writableTmpDirAsHomeHook
+  ];
 
   cargoBuildFlags = [ "-p substudy" ];
 
@@ -31,12 +35,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=cache::tests::test_cache"
   ];
 
-  preCheck = ''
-    # That's to make sure the `test_ai_request_static`
-    # test has access to the cache at `$HOME/.cache`
-    export HOME=$(mktemp -d)
-  '';
-
   postFixup = ''
     wrapProgram "$out/bin/substudy" \
       --prefix PATH : ${lib.makeBinPath [ ffmpeg ]}
diff --git a/pkgs/by-name/su/suitesparse-graphblas/package.nix b/pkgs/by-name/su/suitesparse-graphblas/package.nix
index d8ba9a3471fa..0533c58b9029 100644
--- a/pkgs/by-name/su/suitesparse-graphblas/package.nix
+++ b/pkgs/by-name/su/suitesparse-graphblas/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   cmake,
   gnum4,
+  writableTmpDirAsHomeHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -25,12 +26,9 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     gnum4
+    writableTmpDirAsHomeHook
   ];
 
-  preConfigure = ''
-    export HOME=$(mktemp -d)
-  '';
-
   cmakeFlags = [
     (lib.cmakeBool "GRAPHBLAS_USE_JIT" (
       !(stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64)
diff --git a/pkgs/by-name/sw/swaglyrics/package.nix b/pkgs/by-name/sw/swaglyrics/package.nix
index 9f4d2026f85e..e3d31211c7a3 100644
--- a/pkgs/by-name/sw/swaglyrics/package.nix
+++ b/pkgs/by-name/sw/swaglyrics/package.nix
@@ -3,6 +3,7 @@
   python3,
   fetchFromGitHub,
   ncurses,
+  writableTmpDirAsHomeHook,
 }:
 
 python3.pkgs.buildPythonApplication {
@@ -46,9 +47,7 @@ python3.pkgs.buildPythonApplication {
       ncurses
     ];
 
-  preBuild = ''
-    export HOME=$(mktemp -d)
-  '';
+  nativeBuildInputs = [ writableTmpDirAsHomeHook ];
 
   disabledTests = [
     # Disable tests which touch network
diff --git a/pkgs/by-name/sw/swayr/package.nix b/pkgs/by-name/sw/swayr/package.nix
index 00ee429a6385..be230047cf12 100644
--- a/pkgs/by-name/sw/swayr/package.nix
+++ b/pkgs/by-name/sw/swayr/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromSourcehut,
   rustPlatform,
+  writableTmpDirAsHomeHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -24,9 +25,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # don't build swayrbar
   buildAndTestSubdir = finalAttrs.pname;
 
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
   meta = {
     description = "Window switcher (and more) for sway";
diff --git a/pkgs/by-name/sw/swayrbar/package.nix b/pkgs/by-name/sw/swayrbar/package.nix
index c8debb5954ba..7c314faabb50 100644
--- a/pkgs/by-name/sw/swayrbar/package.nix
+++ b/pkgs/by-name/sw/swayrbar/package.nix
@@ -5,6 +5,7 @@
   makeWrapper,
   withPulseaudio ? false,
   pulseaudio,
+  writableTmpDirAsHomeHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -25,9 +26,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ makeWrapper ];
 
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
   postInstall = lib.optionalString withPulseaudio ''
     wrapProgram "$out/bin/swayrbar" \
diff --git a/pkgs/by-name/tr/troubadix/package.nix b/pkgs/by-name/tr/troubadix/package.nix
index cc453e3fb1c6..29b1761c4310 100644
--- a/pkgs/by-name/tr/troubadix/package.nix
+++ b/pkgs/by-name/tr/troubadix/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   git,
   python3,
+  writableTmpDirAsHomeHook,
 }:
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
@@ -39,12 +40,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   nativeCheckInputs = with python3.pkgs; [
     git
     pytestCheckHook
+    writableTmpDirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   pythonImportsCheck = [ "troubadix" ];
 
   disabledTests = [
diff --git a/pkgs/by-name/tw/twitch-cli/package.nix b/pkgs/by-name/tw/twitch-cli/package.nix
index 5020b0766642..db0e6aa28ac0 100644
--- a/pkgs/by-name/tw/twitch-cli/package.nix
+++ b/pkgs/by-name/tw/twitch-cli/package.nix
@@ -6,6 +6,7 @@
   lib,
   testers,
   twitch-cli,
+  writableTmpDirAsHomeHook,
 }:
 
 buildGoModule (finalAttrs: {
@@ -31,9 +32,7 @@ buildGoModule (finalAttrs: {
     "-X=main.buildVersion=${finalAttrs.version}"
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
   nativeBuildInputs = [ installShellFiles ];
 
diff --git a/pkgs/by-name/vo/volatility3/package.nix b/pkgs/by-name/vo/volatility3/package.nix
index 59e2f10d4d91..256e4c458208 100644
--- a/pkgs/by-name/vo/volatility3/package.nix
+++ b/pkgs/by-name/vo/volatility3/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   makeWrapper,
   python3,
+  writableTmpDirAsHomeHook,
 }:
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
@@ -19,7 +20,10 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   build-system = with python3.pkgs; [ setuptools ];
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    makeWrapper
+    writableTmpDirAsHomeHook
+  ];
 
   dependencies = with python3.pkgs; [
     capstone
@@ -29,10 +33,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     yara-python
   ];
 
-  preBuild = ''
-    export HOME=$(mktemp -d);
-  '';
-
   postFixup = ''
     for executable in vol volshell; do
       wrapProgram $out/bin/$executable \
diff --git a/pkgs/by-name/wa/wayle/package.nix b/pkgs/by-name/wa/wayle/package.nix
index 5dbda2894ad8..ff1286bd5102 100644
--- a/pkgs/by-name/wa/wayle/package.nix
+++ b/pkgs/by-name/wa/wayle/package.nix
@@ -18,6 +18,7 @@
   stdenv,
   udev,
   wrapGAppsHook4,
+  writableTmpDirAsHomeHook,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wayle";
@@ -62,9 +63,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--bin=wayle-settings"
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
   checkFlags = [
     # GTK4 failed to initialize (requires GUI?)
diff --git a/pkgs/by-name/wa/waymore/package.nix b/pkgs/by-name/wa/waymore/package.nix
index 4b2a2db7bc72..2e3af89d0a16 100644
--- a/pkgs/by-name/wa/waymore/package.nix
+++ b/pkgs/by-name/wa/waymore/package.nix
@@ -4,6 +4,7 @@
   python3Packages,
   waymore,
   testers,
+  writableTmpDirAsHomeHook,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -18,9 +19,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-niV9aqBlSz9bkMF9uI34bmlm7Mqg3cDZGjjrtGN01Xk=";
   };
 
-  preBuild = ''
-    export HOME=$(mktemp -d)
-  '';
+  nativeBuildInputs = [ writableTmpDirAsHomeHook ];
 
   build-system = with python3Packages; [
     setuptools
diff --git a/pkgs/by-name/wi/wizer/package.nix b/pkgs/by-name/wi/wizer/package.nix
index 649b85a78103..f7b9f1811daf 100644
--- a/pkgs/by-name/wi/wizer/package.nix
+++ b/pkgs/by-name/wi/wizer/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   testers,
   wizer,
+  writableTmpDirAsHomeHook,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -30,11 +31,7 @@ rustPlatform.buildRustPackage rec {
     "cli"
   ];
 
-  # Setting $HOME to a temporary directory is necessary to prevent checks from failing, as
-  # the test suite creates a cache directory at $HOME/Library/Caches/BytecodeAlliance.wasmtime.
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
   meta = {
     description = "WebAssembly pre-initializer";
diff --git a/pkgs/by-name/za/zapzap/package.nix b/pkgs/by-name/za/zapzap/package.nix
index bcb209bf851f..9c33ae26dfbe 100644
--- a/pkgs/by-name/za/zapzap/package.nix
+++ b/pkgs/by-name/za/zapzap/package.nix
@@ -13,6 +13,7 @@
     hunspellDictsChromium.fr-fr
     hunspellDictsChromium.sv-se
   ],
+  writableTmpDirAsHomeHook,
 }:
 
 let
@@ -37,6 +38,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   nativeBuildInputs = [
     qt6.wrapQtAppsHook
+    writableTmpDirAsHomeHook
   ];
 
   buildInputs = [
@@ -44,10 +46,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     qt6.qtsvg
   ];
 
-  preBuild = ''
-    export HOME=$(mktemp -d)
-  '';
-
   build-system = with python3Packages; [ setuptools ];
 
   dependencies = with python3Packages; [
