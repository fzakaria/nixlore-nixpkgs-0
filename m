From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: mark as broken on darwin (last successful Hydra build 2025)
Date: Wed, 16 Sep 2026 00:12:39 +0000
Message-ID: <563737.patch.a9e7a4364fb1@nixpkgs.nixlore.dev>
In-Reply-To: <563737@nixpkgs.nixlore.dev>
References: <563737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563737/commits/a9e7a4364fb150ac3e20c082bae257c2b97dab52
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/cegui/package.nix                        | 2 ++
 pkgs/by-name/db/db-rest/package.nix                      | 3 +++
 pkgs/by-name/dl/dl-librescore/package.nix                | 2 ++
 pkgs/by-name/dr/driftnet/package.nix                     | 2 ++
 pkgs/by-name/ep/epgstation/package.nix                   | 3 +++
 pkgs/by-name/ex/excalidraw_export/package.nix            | 3 +++
 pkgs/by-name/fa/factoriolab/package.nix                  | 3 +++
 pkgs/by-name/fl/fleng/package.nix                        | 2 ++
 pkgs/by-name/fl/fluent-bit/package.nix                   | 2 ++
 pkgs/by-name/gi/gitlab-elasticsearch-indexer/package.nix | 3 +++
 pkgs/by-name/go/gossip/package.nix                       | 2 ++
 pkgs/by-name/gu/guile-git/package.nix                    | 2 ++
 pkgs/by-name/hs/hsd/package.nix                          | 2 ++
 pkgs/by-name/im/imageworsener/package.nix                | 2 ++
 pkgs/by-name/in/inspircd/package.nix                     | 2 ++
 pkgs/by-name/ka/kanagawa-icon-theme/package.nix          | 2 ++
 pkgs/by-name/ko/kore/package.nix                         | 2 ++
 pkgs/by-name/ku/kubectl-kcl/package.nix                  | 3 +++
 pkgs/by-name/li/libcork/package.nix                      | 2 ++
 pkgs/by-name/li/libcutl/package.nix                      | 2 ++
 pkgs/by-name/li/libe-book/package.nix                    | 2 ++
 pkgs/development/libraries/fmt/default.nix               | 2 ++
 22 files changed, 50 insertions(+)

diff --git a/pkgs/by-name/ce/cegui/package.nix b/pkgs/by-name/ce/cegui/package.nix
index 918fc9182acc..1db62d4840cb 100644
--- a/pkgs/by-name/ce/cegui/package.nix
+++ b/pkgs/by-name/ce/cegui/package.nix
@@ -60,6 +60,8 @@ stdenv.mkDerivation {
   };
 
   meta = {
+    # last successful hydra build on darwin was in 2025
+    broken = stdenv.hostPlatform.isDarwin;
     homepage = "http://cegui.org.uk/";
     description = "C++ Library for creating GUIs";
     mainProgram = "CEGUISampleFramework-0.9999";
diff --git a/pkgs/by-name/db/db-rest/package.nix b/pkgs/by-name/db/db-rest/package.nix
index 761170f118ca..1b93a958bca3 100644
--- a/pkgs/by-name/db/db-rest/package.nix
+++ b/pkgs/by-name/db/db-rest/package.nix
@@ -5,6 +5,7 @@
   nodejs,
   nix-update-script,
   nixosTests,
+  stdenv, # for meta.broken
 }:
 buildNpmPackage rec {
   pname = "db-rest";
@@ -31,6 +32,8 @@ buildNpmPackage rec {
   };
 
   meta = {
+    # last successful hydra build on darwin was in 2025
+    broken = stdenv.hostPlatform.isDarwin;
     description = "Clean REST API wrapping around the Deutsche Bahn API";
     homepage = "https://v6.db.transport.rest/";
     license = lib.licenses.isc;
diff --git a/pkgs/by-name/dl/dl-librescore/package.nix b/pkgs/by-name/dl/dl-librescore/package.nix
index f695244215ea..91f74cc22107 100644
--- a/pkgs/by-name/dl/dl-librescore/package.nix
+++ b/pkgs/by-name/dl/dl-librescore/package.nix
@@ -52,6 +52,8 @@ buildNpmPackage (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
+    # last successful hydra build on darwin was in 2025
+    broken = stdenvNoCC.hostPlatform.isDarwin;
     description = "Download sheet music";
     homepage = "https://github.com/LibreScore/dl-librescore";
     license = lib.licenses.mit;
diff --git a/pkgs/by-name/dr/driftnet/package.nix b/pkgs/by-name/dr/driftnet/package.nix
index 61f71a70081b..5e501bcd0bb3 100644
--- a/pkgs/by-name/dr/driftnet/package.nix
+++ b/pkgs/by-name/dr/driftnet/package.nix
@@ -52,6 +52,8 @@ stdenv.mkDerivation (finalAttrs: {
   env.NIX_CFLAGS_COMPILE = "-Wno-error=int-conversion";
 
   meta = {
+    # last successful hydra build on darwin was in 2025
+    broken = stdenv.hostPlatform.isDarwin;
     description = "Watches network traffic, and picks out and displays JPEG and GIF images for display";
     homepage = "https://github.com/deiv/driftnet";
     changelog = "https://github.com/deiv/driftnet/releases/tag/v${finalAttrs.version}";
diff --git a/pkgs/by-name/ep/epgstation/package.nix b/pkgs/by-name/ep/epgstation/package.nix
index 907203c56ff7..09fa45ca2aa9 100644
--- a/pkgs/by-name/ep/epgstation/package.nix
+++ b/pkgs/by-name/ep/epgstation/package.nix
@@ -8,6 +8,7 @@
   bash,
   nodejs,
   python3,
+  stdenv, # for meta.broken
 }:
 
 buildNpmPackage rec {
@@ -127,6 +128,8 @@ buildNpmPackage rec {
     '';
 
   meta = {
+    # last successful hydra build on darwin was in 2025
+    broken = stdenv.hostPlatform.isDarwin;
     description = "DVR software compatible with Mirakurun";
     homepage = "https://github.com/l3tnun/EPGStation";
     license = lib.licenses.mit;
diff --git a/pkgs/by-name/ex/excalidraw_export/package.nix b/pkgs/by-name/ex/excalidraw_export/package.nix
index 1f118e677a6b..7f2991b4ffba 100644
--- a/pkgs/by-name/ex/excalidraw_export/package.nix
+++ b/pkgs/by-name/ex/excalidraw_export/package.nix
@@ -5,6 +5,7 @@
   cairo,
   pango,
   pkg-config,
+  stdenv, # for meta.broken
 }:
 
 buildNpmPackage {
@@ -35,6 +36,8 @@ buildNpmPackage {
   nativeBuildInputs = [ pkg-config ];
 
   meta = {
+    # last successful hydra build on darwin was in 2025
+    broken = stdenv.hostPlatform.isDarwin;
     description = "CLI to export Excalidraw drawings to SVG and PDF";
     homepage = "https://github.com/Timmmm/excalidraw_export";
     license = lib.licenses.mit;
diff --git a/pkgs/by-name/fa/factoriolab/package.nix b/pkgs/by-name/fa/factoriolab/package.nix
index 81692c667060..bf3ff383185e 100644
--- a/pkgs/by-name/fa/factoriolab/package.nix
+++ b/pkgs/by-name/fa/factoriolab/package.nix
@@ -7,6 +7,7 @@
   jq,
   makeWrapper,
   nix-update-script,
+  stdenv, # for meta.broken
 }:
 buildNpmPackage rec {
   pname = "factoriolab";
@@ -48,6 +49,8 @@ buildNpmPackage rec {
   passthru.updateScript = nix-update-script { };
 
   meta = {
+    # last successful hydra build on darwin was in 2025
+    broken = stdenv.hostPlatform.isDarwin;
     homepage = "https://github.com/factoriolab/factoriolab";
     changelog = "https://github.com/factoriolab/factoriolab/releases/tag/v${version}";
     description = "Angular-based calculator for factory games like Factorio and Dyson Sphere Program";
diff --git a/pkgs/by-name/fl/fleng/package.nix b/pkgs/by-name/fl/fleng/package.nix
index f1b14a8807f9..ff16dca1d698 100644
--- a/pkgs/by-name/fl/fleng/package.nix
+++ b/pkgs/by-name/fl/fleng/package.nix
@@ -16,6 +16,8 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = true;
 
   meta = {
+    # last successful hydra build on darwin was in 2025
+    broken = stdenv.hostPlatform.isDarwin;
     homepage = "http://www.call-with-current-continuation.org/fleng/fleng.html";
     description = "Low level concurrent logic programming language descended from Prolog";
     license = lib.licenses.publicDomain;
diff --git a/pkgs/by-name/fl/fluent-bit/package.nix b/pkgs/by-name/fl/fluent-bit/package.nix
index 5e372c635958..d9b58f25bb47 100644
--- a/pkgs/by-name/fl/fluent-bit/package.nix
+++ b/pkgs/by-name/fl/fluent-bit/package.nix
@@ -122,6 +122,8 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
+    # last successful hydra build on darwin was in 2025
+    broken = stdenv.hostPlatform.isDarwin;
     description = "Fast and lightweight logs and metrics processor for Linux, BSD, OSX and Windows";
     homepage = "https://fluentbit.io";
     license = lib.licenses.asl20;
diff --git a/pkgs/by-name/gi/gitlab-elasticsearch-indexer/package.nix b/pkgs/by-name/gi/gitlab-elasticsearch-indexer/package.nix
index 580a3aa20fe0..e4f89d3c1f20 100644
--- a/pkgs/by-name/gi/gitlab-elasticsearch-indexer/package.nix
+++ b/pkgs/by-name/gi/gitlab-elasticsearch-indexer/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitLab,
   pkg-config,
   icu,
+  stdenv, # for meta.broken
 }:
 let
   codeParserBindings = callPackage ./code-parser.nix { };
@@ -57,6 +58,8 @@ buildGoModule (finalAttrs: {
   };
 
   meta = {
+    # last successful hydra build on darwin was in 2025
+    broken = stdenv.hostPlatform.isDarwin;
     description = "Indexes Git repositories into Elasticsearch for GitLab";
     homepage = "https://gitlab.com/gitlab-org/gitlab-elasticsearch-indexer";
     mainProgram = "gitlab-elasticsearch-indexer";
diff --git a/pkgs/by-name/go/gossip/package.nix b/pkgs/by-name/go/gossip/package.nix
index a0f6c7f6e0e3..32a8afee5a38 100644
--- a/pkgs/by-name/go/gossip/package.nix
+++ b/pkgs/by-name/go/gossip/package.nix
@@ -128,6 +128,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
+    # last successful hydra build on darwin was in 2025
+    broken = stdenv.hostPlatform.isDarwin;
     description = "Desktop client for nostr, an open social media protocol";
     downloadPage = "https://github.com/mikedilger/gossip/releases/tag/${finalAttrs.version}";
     homepage = "https://github.com/mikedilger/gossip";
diff --git a/pkgs/by-name/gu/guile-git/package.nix b/pkgs/by-name/gu/guile-git/package.nix
index 061dddf2d57a..839cf537629e 100644
--- a/pkgs/by-name/gu/guile-git/package.nix
+++ b/pkgs/by-name/gu/guile-git/package.nix
@@ -64,6 +64,8 @@ stdenv.mkDerivation (finalAttrs: {
   __darwinAllowLocalNetworking = true;
 
   meta = {
+    # last successful hydra build on darwin was in 2025
+    broken = stdenv.hostPlatform.isDarwin;
     description = "Bindings to Libgit2 for GNU Guile";
     homepage = "https://gitlab.com/guile-git/guile-git";
     license = lib.licenses.gpl3Plus;
diff --git a/pkgs/by-name/hs/hsd/package.nix b/pkgs/by-name/hs/hsd/package.nix
index eb17054c5e70..3f76dfe58bf0 100644
--- a/pkgs/by-name/hs/hsd/package.nix
+++ b/pkgs/by-name/hs/hsd/package.nix
@@ -35,6 +35,8 @@ buildNpmPackage rec {
   dontNpmBuild = true;
 
   meta = {
+    # last successful hydra build on darwin was in 2025
+    broken = stdenv.hostPlatform.isDarwin;
     changelog = "https://github.com/handshake-org/hsd/blob/${src.rev}/CHANGELOG.md";
     description = "Implementation of the Handshake protocol";
     homepage = "https://github.com/handshake-org/hsd";
diff --git a/pkgs/by-name/im/imageworsener/package.nix b/pkgs/by-name/im/imageworsener/package.nix
index 7c108002c217..b01ae4cae6d7 100644
--- a/pkgs/by-name/im/imageworsener/package.nix
+++ b/pkgs/by-name/im/imageworsener/package.nix
@@ -64,6 +64,8 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
+    # last successful hydra build on darwin was in 2025
+    broken = stdenv.hostPlatform.isDarwin;
     description = "Raster image scaling and processing utility";
     longDescription = ''
       ImageWorsener is a cross-platform command-line utility and library for
diff --git a/pkgs/by-name/in/inspircd/package.nix b/pkgs/by-name/in/inspircd/package.nix
index 024c0aa5a113..3e2ce814b6ce 100644
--- a/pkgs/by-name/in/inspircd/package.nix
+++ b/pkgs/by-name/in/inspircd/package.nix
@@ -229,6 +229,8 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
+    # last successful hydra build on darwin was in 2025
+    broken = stdenv.hostPlatform.isDarwin;
     description = "Modular C++ IRC server";
     license = [
       lib.licenses.gpl2Only
diff --git a/pkgs/by-name/ka/kanagawa-icon-theme/package.nix b/pkgs/by-name/ka/kanagawa-icon-theme/package.nix
index d2e7deb95be8..9f13bcbb3dfa 100644
--- a/pkgs/by-name/ka/kanagawa-icon-theme/package.nix
+++ b/pkgs/by-name/ka/kanagawa-icon-theme/package.nix
@@ -39,6 +39,8 @@ stdenvNoCC.mkDerivation {
   '';
 
   meta = {
+    # last successful hydra build on darwin was in 2025
+    broken = stdenvNoCC.hostPlatform.isDarwin;
     description = "Icon theme for the Kanagawa colour palette";
     homepage = "https://github.com/Fausto-Korpsvart/Kanagawa-GKT-Theme";
     license = lib.licenses.gpl3Only;
diff --git a/pkgs/by-name/ko/kore/package.nix b/pkgs/by-name/ko/kore/package.nix
index 44fc2aecc4cb..b04a8ffa16cf 100644
--- a/pkgs/by-name/ko/kore/package.nix
+++ b/pkgs/by-name/ko/kore/package.nix
@@ -72,6 +72,8 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   meta = {
+    # last successful hydra build on darwin was in 2025
+    broken = stdenv.hostPlatform.isDarwin;
     description = "Easy to use web application framework for C";
     homepage = "https://kore.io";
     license = lib.licenses.isc;
diff --git a/pkgs/by-name/ku/kubectl-kcl/package.nix b/pkgs/by-name/ku/kubectl-kcl/package.nix
index e40f848e88dd..dc8876ce82cb 100644
--- a/pkgs/by-name/ku/kubectl-kcl/package.nix
+++ b/pkgs/by-name/ku/kubectl-kcl/package.nix
@@ -3,6 +3,7 @@
   buildGoModule,
   fetchFromGitHub,
   versionCheckHook,
+  stdenv, # for meta.broken
 }:
 
 buildGoModule (finalAttrs: {
@@ -29,6 +30,8 @@ buildGoModule (finalAttrs: {
   doInstallCheck = true;
 
   meta = {
+    # last successful hydra build on darwin was in 2025
+    broken = stdenv.hostPlatform.isDarwin;
     description = "Work with Kubernetes manifests using the KCL programming language";
     mainProgram = "kubectl-kcl";
     homepage = "https://github.com/kcl-lang/kubectl-kcl";
diff --git a/pkgs/by-name/li/libcork/package.nix b/pkgs/by-name/li/libcork/package.nix
index 8d0afc371a73..0e60f407e103 100644
--- a/pkgs/by-name/li/libcork/package.nix
+++ b/pkgs/by-name/li/libcork/package.nix
@@ -49,6 +49,8 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
+    # last successful hydra build on darwin was in 2025
+    broken = stdenv.hostPlatform.isDarwin;
     homepage = "https://github.com/dcreager/libcork";
     description = "Simple, easily embeddable cross-platform C library";
     mainProgram = "cork-hash";
diff --git a/pkgs/by-name/li/libcutl/package.nix b/pkgs/by-name/li/libcutl/package.nix
index 0fce6200c4e6..a2066b116369 100644
--- a/pkgs/by-name/li/libcutl/package.nix
+++ b/pkgs/by-name/li/libcutl/package.nix
@@ -25,6 +25,8 @@ gccStdenv.mkDerivation (finalAttrs: {
   doCheck = true;
 
   meta = {
+    # last successful hydra build on darwin was in 2025
+    broken = gccStdenv.hostPlatform.isDarwin;
     description = "C++ utility library from Code Synthesis";
     longDescription = ''
       libcutl is a C++ utility library.
diff --git a/pkgs/by-name/li/libe-book/package.nix b/pkgs/by-name/li/libe-book/package.nix
index 4f03d36e08c4..ba4b33129f70 100644
--- a/pkgs/by-name/li/libe-book/package.nix
+++ b/pkgs/by-name/li/libe-book/package.nix
@@ -50,6 +50,8 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   meta = {
+    # last successful hydra build on darwin was in 2025
+    broken = stdenv.hostPlatform.isDarwin;
     description = "Library for import of reflowable e-book formats";
     license = lib.licenses.lgpl21Plus;
     maintainers = with lib.maintainers; [ raskin ];
diff --git a/pkgs/development/libraries/fmt/default.nix b/pkgs/development/libraries/fmt/default.nix
index a3bcaac532e9..fdbfdc4eb859 100644
--- a/pkgs/development/libraries/fmt/default.nix
+++ b/pkgs/development/libraries/fmt/default.nix
@@ -54,6 +54,8 @@ let
       };
 
       meta = {
+        # last successful hydra build on darwin was in 2025
+        broken = lib.versionOlder version "11" && stdenv.hostPlatform.isDarwin;
         description = "Small, safe and fast formatting library";
         longDescription = ''
           fmt (formerly cppformat) is an open-source formatting library. It can be
