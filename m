From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Pakcages.glean-sdk: drop
Date: Thu, 11 Jun 2026 20:06:20 +0000
Message-ID: <530844.patch.66d715dab55e@nixpkgs.nixlore.dev>
In-Reply-To: <530844@nixpkgs.nixlore.dev>
References: <530844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530844/commits/66d715dab55ee3fd6ed1d67ccd35d4dee70da948
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 .../python-modules/glean-sdk/default.nix      | 65 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 67 deletions(-)
 delete mode 100644 pkgs/development/python-modules/glean-sdk/default.nix

diff --git a/pkgs/development/python-modules/glean-sdk/default.nix b/pkgs/development/python-modules/glean-sdk/default.nix
deleted file mode 100644
index 69d8006deb40..000000000000
--- a/pkgs/development/python-modules/glean-sdk/default.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  stdenv,
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  glean-parser,
-  pytest-localserver,
-  pytestCheckHook,
-  rustPlatform,
-  semver,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "glean-sdk";
-  version = "64.0.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "mozilla";
-    repo = "glean";
-    rev = "v${version}";
-    hash = "sha256-6UAZkVBxFJ1CWRn9enCLBBidIugAtxP7stbYlhh1ArA=";
-  };
-
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit pname version src;
-    hash = "sha256-Ppc+6ex3yLC4xuhbZGZDKLqxDjSdGpgrLDpbbbqMgPY=";
-  };
-
-  build-system = [
-    rustPlatform.cargoSetupHook
-    rustPlatform.maturinBuildHook
-    setuptools
-  ];
-
-  dependencies = [
-    glean-parser
-    semver
-  ];
-
-  nativeCheckInputs = [
-    pytest-localserver
-    pytestCheckHook
-  ];
-
-  enabledTestPaths = [ "glean-core/python/tests" ];
-
-  disabledTests = [
-    # RuntimeError: No ping received.
-    "test_client_activity_api"
-    "test_flipping_upload_enabled_respects_order_of_events"
-    # A warning causes this test to fail
-    "test_get_language_tag_reports_the_tag_for_the_default_locale"
-  ];
-
-  pythonImportsCheck = [ "glean" ];
-
-  meta = {
-    broken = stdenv.hostPlatform.isDarwin;
-    description = "Telemetry client libraries and are a part of the Glean project";
-    homepage = "https://mozilla.github.io/glean/book/index.html";
-    license = lib.licenses.mpl20;
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index a7d277f88617..cd5d31600add 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -244,6 +244,7 @@ mapAliases {
   GeoIP = throw "'GeoIP' has been renamed to/replaced by 'geoip'"; # Converted to throw 2025-10-29
   github3_py = throw "'github3_py' has been renamed to/replaced by 'github3-py'"; # Converted to throw 2025-10-29
   GitPython = throw "'GitPython' has been renamed to/replaced by 'gitpython'"; # Converted to throw 2025-10-29
+  glean-sdk = throw "'glean-sdk' has been removed, as it was broken and unmaintained in nixpkgs"; # Added 2026-06-11
   google_api_python_client = throw "'google_api_python_client' has been renamed to/replaced by 'google-api-python-client'"; # Converted to throw 2025-10-29
   googleapis_common_protos = throw "'googleapis_common_protos' has been renamed to/replaced by 'googleapis-common-protos'"; # Converted to throw 2025-10-29
   gotrue = throw "'gotrue' has been replaced by 'supabase-auth'"; # Added 2026-03-08
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bd369638c47a..860eaa7f879d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6428,8 +6428,6 @@ self: super: with self; {
 
   glean-parser = callPackage ../development/python-modules/glean-parser { };
 
-  glean-sdk = callPackage ../development/python-modules/glean-sdk { };
-
   glfw = callPackage ../development/python-modules/glfw { };
 
   gliner = callPackage ../development/python-modules/gliner { };
