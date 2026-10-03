From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: fetchFromGitea -> fetchFromCodeberg
Date: Sat, 03 Oct 2026 16:48:43 +0000
Message-ID: <569892.patch.dc722725006f@nixpkgs.nixlore.dev>
In-Reply-To: <569892@nixpkgs.nixlore.dev>
References: <569892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569892/commits/dc722725006fdb5596b5f2ca03f56099ff6655d4
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aq/aquosctl/package.nix                       | 5 ++---
 pkgs/by-name/gu/guile-fibers/package.nix                   | 5 ++---
 pkgs/by-name/ld/ldash/package.nix                          | 5 ++---
 pkgs/by-name/le/leviculum/package.nix                      | 5 ++---
 pkgs/by-name/po/polkit-stdin-agent/package.nix             | 5 ++---
 pkgs/by-name/sb/sbom-compliance-tool/package.nix           | 5 ++---
 pkgs/by-name/sp/spectral-mic/package.nix                   | 5 ++---
 pkgs/by-name/th/the-foundation/package.nix                 | 5 ++---
 pkgs/by-name/va/vacask/package.nix                         | 5 ++---
 pkgs/by-name/wl/wl-vapi-gen/package.nix                    | 5 ++---
 pkgs/development/python-modules/indicio/default.nix        | 5 ++---
 pkgs/development/python-modules/licomp-toolkit/default.nix | 5 ++---
 pkgs/development/python-modules/licomp/default.nix         | 5 ++---
 13 files changed, 26 insertions(+), 39 deletions(-)

diff --git a/pkgs/by-name/aq/aquosctl/package.nix b/pkgs/by-name/aq/aquosctl/package.nix
index e83cba74806c..fb75fb66dcd8 100644
--- a/pkgs/by-name/aq/aquosctl/package.nix
+++ b/pkgs/by-name/aq/aquosctl/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
 }:
 
 let
@@ -11,8 +11,7 @@ stdenv.mkDerivation {
   inherit pname;
   version = "0-unstable-2014-04-06";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "jdwhite";
     repo = "aquosctl";
     rev = "b5e48d9ef848188b97dfb24bfcc99d5196cab5f6";
diff --git a/pkgs/by-name/gu/guile-fibers/package.nix b/pkgs/by-name/gu/guile-fibers/package.nix
index 3a862431ff2b..ce1052a4b7a6 100644
--- a/pkgs/by-name/gu/guile-fibers/package.nix
+++ b/pkgs/by-name/gu/guile-fibers/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   autoreconfHook,
   guile,
   libevent,
@@ -13,8 +13,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "guile-fibers";
   version = "1.4.3";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "guile";
     repo = "fibers";
     rev = "v${finalAttrs.version}";
diff --git a/pkgs/by-name/ld/ldash/package.nix b/pkgs/by-name/ld/ldash/package.nix
index 4e7a78529154..0fa58ceffdba 100644
--- a/pkgs/by-name/ld/ldash/package.nix
+++ b/pkgs/by-name/ld/ldash/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   rustPlatform,
-  fetchFromGitea,
+  fetchFromCodeberg,
   nix-update-script,
 }:
 
@@ -10,8 +10,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "1.3.1";
   __structuredAttrs = true;
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "md-weber";
     repo = "ldash";
     tag = "v${finalAttrs.version}";
diff --git a/pkgs/by-name/le/leviculum/package.nix b/pkgs/by-name/le/leviculum/package.nix
index ac2ab226ef99..c956c3816ed8 100644
--- a/pkgs/by-name/le/leviculum/package.nix
+++ b/pkgs/by-name/le/leviculum/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   rustPlatform,
-  fetchFromGitea,
+  fetchFromCodeberg,
   pkg-config,
   udev,
   versionCheckHook,
@@ -13,8 +13,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "0.9.0";
   __structuredAttrs = true;
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "Lew_Palm";
     repo = "leviculum";
     tag = "v${finalAttrs.version}";
diff --git a/pkgs/by-name/po/polkit-stdin-agent/package.nix b/pkgs/by-name/po/polkit-stdin-agent/package.nix
index 66f5f6be92ff..7f8b7e3541d2 100644
--- a/pkgs/by-name/po/polkit-stdin-agent/package.nix
+++ b/pkgs/by-name/po/polkit-stdin-agent/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   rustPlatform,
-  fetchFromGitea,
+  fetchFromCodeberg,
   nix-update-script,
   nixosTests,
 }:
@@ -10,8 +10,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "polkit-stdin-agent";
   version = "0.3.3";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "r-vdp";
     repo = "polkit-stdin-agent";
     tag = "v${finalAttrs.version}";
diff --git a/pkgs/by-name/sb/sbom-compliance-tool/package.nix b/pkgs/by-name/sb/sbom-compliance-tool/package.nix
index fc70c2c62614..94f7132da2c6 100644
--- a/pkgs/by-name/sb/sbom-compliance-tool/package.nix
+++ b/pkgs/by-name/sb/sbom-compliance-tool/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   python3Packages,
-  fetchFromGitea,
+  fetchFromCodeberg,
   cyclonedx-python,
 }:
 
@@ -11,8 +11,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pyproject = true;
   __structuredAttrs = true;
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "software-compliance-org";
     repo = "sbom-compliance-tool";
     tag = finalAttrs.version;
diff --git a/pkgs/by-name/sp/spectral-mic/package.nix b/pkgs/by-name/sp/spectral-mic/package.nix
index 702ede9af6b9..8e1a949970d9 100644
--- a/pkgs/by-name/sp/spectral-mic/package.nix
+++ b/pkgs/by-name/sp/spectral-mic/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   rustPlatform,
-  fetchFromGitea,
+  fetchFromCodeberg,
   pkg-config,
   makeWrapper,
   libxkbcommon,
@@ -33,8 +33,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   __structuredAttrs = true;
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "mmc";
     repo = "spectral";
     tag = "v${finalAttrs.version}";
diff --git a/pkgs/by-name/th/the-foundation/package.nix b/pkgs/by-name/th/the-foundation/package.nix
index e28a1e10be68..76f7d3f5f163 100644
--- a/pkgs/by-name/th/the-foundation/package.nix
+++ b/pkgs/by-name/th/the-foundation/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   cmake,
   pkg-config,
   curl,
@@ -15,8 +15,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "the-foundation";
   version = "1.13.1";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "skyjake";
     repo = "the_Foundation";
     rev = "v${finalAttrs.version}";
diff --git a/pkgs/by-name/va/vacask/package.nix b/pkgs/by-name/va/vacask/package.nix
index 013d1ed05e59..a71d539ba230 100644
--- a/pkgs/by-name/va/vacask/package.nix
+++ b/pkgs/by-name/va/vacask/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   nix-update-script,
   runCommand,
 
@@ -62,8 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
   strictDeps = true;
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "arpadbuermen";
     repo = "VACASK";
     tag = "_${finalAttrs.version}";
diff --git a/pkgs/by-name/wl/wl-vapi-gen/package.nix b/pkgs/by-name/wl/wl-vapi-gen/package.nix
index 6b22008deb28..a9074257bdd0 100644
--- a/pkgs/by-name/wl/wl-vapi-gen/package.nix
+++ b/pkgs/by-name/wl/wl-vapi-gen/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   meson,
   ninja,
   python3,
@@ -14,8 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
   __structuredAttrs = true;
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "kotontrion";
     repo = "wl-vapi-gen";
     tag = finalAttrs.version;
diff --git a/pkgs/development/python-modules/indicio/default.nix b/pkgs/development/python-modules/indicio/default.nix
index f6679d398f1b..432b74a63936 100644
--- a/pkgs/development/python-modules/indicio/default.nix
+++ b/pkgs/development/python-modules/indicio/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitea,
+  fetchFromCodeberg,
 
   # build-system
   uv-build,
@@ -16,8 +16,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
   __structuredAttrs = true;
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "victorpoughon";
     repo = "indicio";
     tag = finalAttrs.version;
diff --git a/pkgs/development/python-modules/licomp-toolkit/default.nix b/pkgs/development/python-modules/licomp-toolkit/default.nix
index f34d8ea1d8c5..7728335e34c8 100644
--- a/pkgs/development/python-modules/licomp-toolkit/default.nix
+++ b/pkgs/development/python-modules/licomp-toolkit/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitea,
+  fetchFromCodeberg,
 
   # build-system
   setuptools,
@@ -29,8 +29,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
   __structuredAttrs = true;
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "software-compliance-org";
     repo = "licomp-toolkit";
     tag = finalAttrs.version;
diff --git a/pkgs/development/python-modules/licomp/default.nix b/pkgs/development/python-modules/licomp/default.nix
index 961ed68edb69..9ec29e091b64 100644
--- a/pkgs/development/python-modules/licomp/default.nix
+++ b/pkgs/development/python-modules/licomp/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitea,
+  fetchFromCodeberg,
 
   # build-system
   setuptools,
@@ -20,8 +20,7 @@ buildPythonPackage (finalAttrs: {
   pyproject = true;
   __structuredAttrs = true;
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "software-compliance-org";
     repo = "licomp";
     tag = finalAttrs.version;
