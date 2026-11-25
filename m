From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.crowdstrike-falconpy: rename from falconpy
Date: Wed, 25 Nov 2026 23:16:37 +0000
Message-ID: <593338.patch.4f41d5705822@nixpkgs.nixlore.dev>
In-Reply-To: <593338@nixpkgs.nixlore.dev>
References: <593338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593338/commits/4f41d57058222a4b2330aeaa56c2cdaeff8c04d3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit 4925428ddb3d6d1193a8f4ba2e761c7be8f3a1c0)
---
 .../crowdstrike-falconpy/default.nix          | 36 +++++++++++++++++++
 .../python-modules/falconpy/default.nix       | 36 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +--
 4 files changed, 39 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/development/python-modules/crowdstrike-falconpy/default.nix
 delete mode 100644 pkgs/development/python-modules/falconpy/default.nix

diff --git a/pkgs/development/python-modules/crowdstrike-falconpy/default.nix b/pkgs/development/python-modules/crowdstrike-falconpy/default.nix
new file mode 100644
index 000000000000..8757b6b9de5d
--- /dev/null
+++ b/pkgs/development/python-modules/crowdstrike-falconpy/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  requests,
+}:
+
+buildPythonPackage rec {
+  pname = "crowdstrike-falconpy";
+  version = "1.6.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "CrowdStrike";
+    repo = "falconpy";
+    tag = "v${version}";
+    hash = "sha256-tdok06CnjpzGrWOaNA0OrNFxWzlW23y/7Rg/LmZ93+k=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    requests
+  ];
+
+  pythonImportsCheck = [ "falconpy" ];
+
+  meta = {
+    description = "CrowdStrike Falcon SDK for Python";
+    homepage = "https://github.com/CrowdStrike/falconpy";
+    changelog = "https://github.com/CrowdStrike/falconpy/releases/tag/${src.tag}";
+    license = lib.licenses.unlicense;
+    maintainers = with lib.maintainers; [ levigross ];
+  };
+}
diff --git a/pkgs/development/python-modules/falconpy/default.nix b/pkgs/development/python-modules/falconpy/default.nix
deleted file mode 100644
index d62f3afad5a9..000000000000
--- a/pkgs/development/python-modules/falconpy/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  hatchling,
-  requests,
-}:
-
-buildPythonPackage rec {
-  pname = "falconpy";
-  version = "1.6.3";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "CrowdStrike";
-    repo = "falconpy";
-    tag = "v${version}";
-    hash = "sha256-tdok06CnjpzGrWOaNA0OrNFxWzlW23y/7Rg/LmZ93+k=";
-  };
-
-  build-system = [ hatchling ];
-
-  dependencies = [
-    requests
-  ];
-
-  pythonImportsCheck = [ "falconpy" ];
-
-  meta = {
-    description = "CrowdStrike Falcon SDK for Python";
-    homepage = "https://github.com/CrowdStrike/falconpy";
-    changelog = "https://github.com/CrowdStrike/falconpy/releases/tag/${src.tag}";
-    license = lib.licenses.unlicense;
-    maintainers = with lib.maintainers; [ levigross ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index adec70215159..10cc856fdec9 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -270,6 +270,7 @@ mapAliases {
   face_recognition = throw "'face_recognition' has been renamed to/replaced by 'face-recognition'"; # Converted to throw 2025-10-29
   face_recognition_models = throw "'face_recognition_models' has been renamed to/replaced by 'face-recognition-models'"; # Converted to throw 2025-10-29
   factory_boy = throw "'factory_boy' has been renamed to/replaced by 'factory-boy'"; # Converted to throw 2025-10-29
+  falconpy = crowdstrike-falconpy; # added 2026-11-25
   fasthtml = python-fasthtml; # Added 2026-07-11
   fastnlo_toolkit = throw "'fastnlo_toolkit' has been renamed to/replaced by 'fastnlo-toolkit'"; # Converted to throw 2025-10-29
   fasttext-predict = throw "'fasttext-predict' has been removed as the only consumer searxng removed its usage"; # Added 2026-03-11
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 694a431febfc..e2dc467aca5b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3875,6 +3875,8 @@ self: super: with self; {
 
   crossplane = callPackage ../development/python-modules/crossplane { };
 
+  crowdstrike-falconpy = callPackage ../development/python-modules/crowdstrike-falconpy { };
+
   crownstone-cloud = callPackage ../development/python-modules/crownstone-cloud { };
 
   crownstone-core = callPackage ../development/python-modules/crownstone-core { };
@@ -6006,8 +6008,6 @@ self: super: with self; {
 
   falcon-cors = callPackage ../development/python-modules/falcon-cors { };
 
-  falconpy = callPackage ../development/python-modules/falconpy { };
-
   faraday-agent-parameters-types =
     callPackage ../development/python-modules/faraday-agent-parameters-types
       { };
