From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pdfding: 1.5.1 -> 1.6.3
Date: Tue, 03 Mar 2026 10:06:32 +0000
Message-ID: <496164.patch.c5dbcecb6aa2@nixpkgs.nixlore.dev>
In-Reply-To: <496164@nixpkgs.nixlore.dev>
References: <496164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496164/commits/c5dbcecb6aa23c4744907e7dc5db288872fba3b9
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 nixos/tests/web-apps/pdfding/basic.nix      |  1 +
 nixos/tests/web-apps/pdfding/postgres.nix   |  4 +-
 nixos/tests/web-apps/pdfding/s3-backups.nix |  1 +
 pkgs/by-name/pd/pdfding/frontend.nix        |  7 ++-
 pkgs/by-name/pd/pdfding/package.nix         | 50 +++++++--------------
 5 files changed, 25 insertions(+), 38 deletions(-)

diff --git a/nixos/tests/web-apps/pdfding/basic.nix b/nixos/tests/web-apps/pdfding/basic.nix
index d2a1df8a5d7e..7b2d5154a7bb 100644
--- a/nixos/tests/web-apps/pdfding/basic.nix
+++ b/nixos/tests/web-apps/pdfding/basic.nix
@@ -56,6 +56,7 @@
 
       # create admin
       machine.wait_for_unit("multi-user.target")
+      machine.wait_for_open_port(${toString port})
       machine.succeed("DJANGO_SUPERUSER_PASSWORD=admin pdfding-manage createsuperuser --no-input --username admin --email admin@localhost")
 
       cookie_jar = "/tmp/cookies.txt"
diff --git a/nixos/tests/web-apps/pdfding/postgres.nix b/nixos/tests/web-apps/pdfding/postgres.nix
index 0fb9c174dc1a..f7fa5d3c267f 100644
--- a/nixos/tests/web-apps/pdfding/postgres.nix
+++ b/nixos/tests/web-apps/pdfding/postgres.nix
@@ -32,6 +32,7 @@
   testScript =
     { nodes, ... }:
     let
+      inherit (nodes.machine.services.pdfding) port;
       stateDir = "/var/lib/pdfding";
     in
     # py
@@ -41,6 +42,7 @@
 
       # create admin
       machine.wait_for_unit("multi-user.target")
+      machine.wait_for_open_port(${toString port})
 
       machine.succeed("DJANGO_SUPERUSER_PASSWORD=admin pdfding-manage createsuperuser --no-input --username admin --email admin@localhost")
 
@@ -74,7 +76,7 @@
   interactive.nodes.machine =
     { config, ... }:
     let
-      port = config.services.pdfding.port;
+      inherit (config.services.pdfding) port;
     in
     {
       # not needed, only for manual interactive debugging
diff --git a/nixos/tests/web-apps/pdfding/s3-backups.nix b/nixos/tests/web-apps/pdfding/s3-backups.nix
index 1339ab555114..4a56ec8738ad 100644
--- a/nixos/tests/web-apps/pdfding/s3-backups.nix
+++ b/nixos/tests/web-apps/pdfding/s3-backups.nix
@@ -109,6 +109,7 @@ in
 
       # create admin
       machine.wait_for_unit("multi-user.target")
+      machine.wait_for_open_port(${toString port})
       machine.succeed("DJANGO_SUPERUSER_PASSWORD=admin pdfding-manage createsuperuser --no-input --username admin --email admin@localhost")
 
       # login
diff --git a/pkgs/by-name/pd/pdfding/frontend.nix b/pkgs/by-name/pd/pdfding/frontend.nix
index c408df8cdf9f..dcdb4b06bff0 100644
--- a/pkgs/by-name/pd/pdfding/frontend.nix
+++ b/pkgs/by-name/pd/pdfding/frontend.nix
@@ -1,6 +1,5 @@
 {
   stdenv,
-  fetchpatch2,
   fetchNpmDeps,
   fetchzip,
   fetchFromGitHub,
@@ -28,18 +27,18 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "pdfding-frontend";
-  version = "1.5.1";
+  version = "1.6.3";
   src = fetchFromGitHub {
     owner = "mrmn2";
     repo = "PdfDing";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PXkD+2k8/LmMWzZAj8qEK4mLoOKS4mDWcqe8AgoCdBU=";
+    hash = "sha256-Qfw5urcUsVMxaVeVQeZkG8x5aK29y1HrcRY69AbdUXA=";
   };
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
     name = "pdfding-frontend-${finalAttrs.version}-npm-deps";
-    hash = "sha256-SgL8QhRGONGhJBu6b8HSVqZPzJ+NojhVClBEH5ajCcc=";
+    hash = "sha256-XsaVnl7JNitRVDVxk82jy3/P81TgVK4EoXIrWSBPDVQ=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/pd/pdfding/package.nix b/pkgs/by-name/pd/pdfding/package.nix
index d8ab658b72ee..f9f66c85a1df 100644
--- a/pkgs/by-name/pd/pdfding/package.nix
+++ b/pkgs/by-name/pd/pdfding/package.nix
@@ -2,7 +2,6 @@
   lib,
   callPackage,
   fetchFromGitHub,
-  fetchpatch2,
   makeWrapper,
   nixosTests,
 
@@ -13,30 +12,18 @@ let
 in
 python.pkgs.buildPythonPackage (finalAttrs: {
   pname = "pdfding";
-  version = "1.5.1";
+  version = "1.6.3";
   src = fetchFromGitHub {
     owner = "mrmn2";
     repo = "PdfDing";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PXkD+2k8/LmMWzZAj8qEK4mLoOKS4mDWcqe8AgoCdBU=";
+    hash = "sha256-Qfw5urcUsVMxaVeVQeZkG8x5aK29y1HrcRY69AbdUXA=";
   };
   pyproject = true;
 
-  patches = [
-    # fixes two tests, remove patch in the next version
-    # https://github.com/mrmn2/PdfDing/pull/248
-    (fetchpatch2 {
-      url = "https://github.com/mrmn2/PdfDing/commit/24df5a82ffb1d60162978791b716f67d20128a22.patch?full_index=1";
-      hash = "sha256-N3FtPQGSOFeUbVcinXK9kJM6hZOn4YdJJVWe4VXb8pE=";
-    })
-  ];
-
   # remove supervisor from dependencies
   postPatch = ''
     sed -i 's/supervisor.*$//' pyproject.toml
-
-    substituteInPlace pdfding/backup/tests/test_management.py pdfding/backup/tests/test_tasks.py \
-      --replace-fail "Path(__file__).parents[2]" "Path('$PDFDING_OUT_DIR')"
   '';
 
   dependencies =
@@ -68,6 +55,7 @@ python.pkgs.buildPythonPackage (finalAttrs: {
       requests
     ]
     ++ qrcode.optional-dependencies.pil
+    ++ django-allauth.optional-dependencies.mfa
     ++ django-allauth.optional-dependencies.socialaccount;
 
   build-system = with python.pkgs; [ poetry-core ];
@@ -139,36 +127,31 @@ python.pkgs.buildPythonPackage (finalAttrs: {
   pythonRelaxDeps = [
     "django"
     "django-allauth"
-    "django-htmx"
+    "gunicorn"
+    "markdown"
+    "nh3"
     "pypdf"
-    "ruamel-yaml"
+    "whitenoise"
   ];
 
-  nativeCheckInputs = with python.pkgs; [
+  checkInputs = with python.pkgs; [
+    fido2
     pytest-django
-    pytestCheckHook
   ];
 
-  # from .github/workflows/tests.yaml
-  pytestFlags = [
-    "--ignore=e2e"
+  nativeCheckInputs = with python.pkgs; [
+    pytestCheckHook
   ];
 
-  disabledTests = [
-    # broken tests in 1.5.0
-    "test_adjust_file_paths_to_ws_collection"
-    "test_oidc_callback" # AssertionError: 200 != 401
-  ];
+  # from .github/workflows/tests.yaml
+  pytestFlags = [ "--ignore=e2e" ];
 
-  /*
-    fix two breaking tests by providing full out path
-    AssertionError: Calls not found
-    AssertionError: 'add_file_to_minio' does not contain all of ...
-  */
   preCheck = ''
     # dev.py is required for tests, restore it
     mv dev.py.bak $PDFDING_OUT_DIR/core/settings/dev.py
 
+    export DATA_DIR=$PWD/pdfding
+
     # tests should run in pdfding directory
     pushd pdfding
   '';
@@ -177,6 +160,8 @@ python.pkgs.buildPythonPackage (finalAttrs: {
     # come out of the pdfding directory
     popd
 
+    unset DATA_DIR
+
     # remove dev.py
     rm $PDFDING_OUT_DIR/core/settings/dev.py
   '';
@@ -199,7 +184,6 @@ python.pkgs.buildPythonPackage (finalAttrs: {
     homepage = "https://pdfding.com";
     license = lib.licenses.agpl3Only;
     mainProgram = "pdfding-manage";
-    maintainers = with lib.maintainers; [ phanirithvij ];
     platforms = lib.platforms.unix;
     teams = with lib.teams; [ ngi ];
   };
