From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.stac-validator: rename to stac-valid following upstream package rename on pypi
Date: Sat, 21 Nov 2026 22:04:13 +0000
Message-ID: <591498.patch.327ca084d53d@nixpkgs.nixlore.dev>
In-Reply-To: <591498@nixpkgs.nixlore.dev>
References: <591498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591498/commits/327ca084d53d5866defd665221d21c5e5bf1e0ae
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/stac-valid/default.nix     | 51 +++++++++++++++++++
 .../python-modules/stac-validator/default.nix | 51 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 +-
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 6 files changed, 55 insertions(+), 53 deletions(-)
 create mode 100644 pkgs/development/python-modules/stac-valid/default.nix
 delete mode 100644 pkgs/development/python-modules/stac-validator/default.nix

diff --git a/pkgs/development/python-modules/stac-valid/default.nix b/pkgs/development/python-modules/stac-valid/default.nix
new file mode 100644
index 000000000000..1f46a75cc9c8
--- /dev/null
+++ b/pkgs/development/python-modules/stac-valid/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+
+  # build systems
+  setuptools,
+  # runtime deps
+  click,
+  fastjsonschema,
+  jsonschema,
+  pyyaml,
+  requests,
+  tqdm,
+}:
+buildPythonPackage rec {
+  pname = "stac-valid";
+  version = "4.6.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "StacLabs";
+    repo = "stac-validator";
+    tag = "v${version}";
+    hash = "sha256-H4vhinsfOY4kM2YRGJrl8+9Wj91gKo5aj8sTZV/LHX0=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonRelaxDeps = [
+    "click"
+  ];
+
+  dependencies = [
+    click
+    fastjsonschema
+    jsonschema
+    pyyaml
+    requests
+    tqdm
+  ];
+
+  pythonImportsCheck = [ "stac_validator" ];
+
+  meta = {
+    description = "Validator for the SpatioTemporal Asset Catalog (STAC) specification";
+    homepage = "https://github.com/StacLabs/stac-validator";
+    license = lib.licenses.asl20;
+    teams = [ lib.teams.geospatial ];
+  };
+}
diff --git a/pkgs/development/python-modules/stac-validator/default.nix b/pkgs/development/python-modules/stac-validator/default.nix
deleted file mode 100644
index e0f7231659ed..000000000000
--- a/pkgs/development/python-modules/stac-validator/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildPythonPackage,
-
-  # build systems
-  setuptools,
-  # runtime deps
-  click,
-  fastjsonschema,
-  jsonschema,
-  pyyaml,
-  requests,
-  tqdm,
-}:
-buildPythonPackage rec {
-  pname = "stac-validator";
-  version = "4.6.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "StacLabs";
-    repo = "stac-validator";
-    tag = "v${version}";
-    hash = "sha256-H4vhinsfOY4kM2YRGJrl8+9Wj91gKo5aj8sTZV/LHX0=";
-  };
-
-  build-system = [ setuptools ];
-
-  pythonRelaxDeps = [
-    "click"
-  ];
-
-  dependencies = [
-    click
-    fastjsonschema
-    jsonschema
-    pyyaml
-    requests
-    tqdm
-  ];
-
-  pythonImportsCheck = [ "stac_validator" ];
-
-  meta = {
-    description = "Validator for the SpatioTemporal Asset Catalog (STAC) specification";
-    homepage = "https://github.com/StacLabs/stac-validator";
-    license = lib.licenses.asl20;
-    teams = [ lib.teams.geospatial ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 93f990b455ce..0e89b59762e1 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2611,6 +2611,7 @@ mapAliases {
   sshd-openpgpg-auth = throw "'sshd-openpgpg-auth' has been removed as it is no longer maintained and fails a few tests."; # Added 2026-10-23
   ssl-proxy = throw "'ssl-proxy' has been removed as it was unmaintained both upstream and in nixpkgs, pinned to dangerously old version of go crypto."; # Added 2026-10-17
   ssm-agent = throw "'ssm-agent' has been renamed to/replaced by 'amazon-ssm-agent'"; # Converted to throw 2025-10-27
+  stac-validator = warnAlias "'stac-validator' has been renamed to 'stac-valid', following upstream's rename" stac-valid; # Added 2026-11-21
   stacer = throw "'stacer' has been removed because it was abandoned upstream and relied upon vulnerable software"; # Added 2025-11-08
   stalwart = warnAlias "`stalwart` is currently pinned to `0.15.5`. If `0.16.x` is needed, it is available as `stalwart_0_16`. Note: `stalwart_0_16` is not compatible with `services.stalwart` at this time." stalwart_0_15;
   stalwart-mail = warnAlias "'stalwart-mail' has been renamed to/replaced by 'stalwart'" stalwart; # Added 2026-01-19
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 84975494cd37..78f9eb350066 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1406,7 +1406,7 @@ with pkgs;
     haskellPackages.generateOptparseApplicativeCompletions [ "cabal2nix" ] haskellPackages.cabal2nix
   );
 
-  stac-validator = with python3Packages; toPythonApplication stac-validator;
+  stac-valid = with python3Packages; toPythonApplication stac-valid;
 
   stack2nix =
     with haskell.lib;
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 1a14a54d3f3b..6f69726cf7c1 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -795,6 +795,7 @@ mapAliases {
   sqlalchemy-views = throw "'sqlalchemy-views' has been removed as it was broken and unmaintained upstream"; # Added 2025-11-09
   sqlalchemy_1_3 = throw "'sqlalchemy_1_3' has been removed because it was actually version 1.4.54"; # added 2026-07-20
   sqlalchemy_migrate = throw "'sqlalchemy_migrate' has been renamed to/replaced by 'sqlalchemy-migrate'"; # Converted to throw 2025-10-29
+  stac-validator = warnAlias "'stac-validator' has been renamed to 'stac-valid', following upstream's rename" stac-valid; # Added 2026-11-21
   statistics = throw "'statistics' has been removed because it is unmaintained upstream"; # Added 2026-09-05
   steamship = throw "'steamship' has been removed because it is broken and unmaintained upstream"; # Added 2026-05-06
   steamworkspy = warnAlias "'steamworkspy' has been renamed to 'steamworks' to match the upstream distribution name" steamworks; # Added 2026-09-19
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6ad449099eb2..784ce74a9b30 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20263,7 +20263,7 @@ self: super: with self; {
 
   stable-baselines3 = callPackage ../development/python-modules/stable-baselines3 { };
 
-  stac-validator = callPackage ../development/python-modules/stac-validator { };
+  stac-valid = callPackage ../development/python-modules/stac-valid { };
 
   stack-data = callPackage ../development/python-modules/stack-data { };
 
