From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.applicationinsights: modernize
Date: Fri, 05 Jun 2026 02:44:18 +0000
Message-ID: <528192.patch.4653c84dc890@nixpkgs.nixlore.dev>
In-Reply-To: <528192@nixpkgs.nixlore.dev>
References: <528192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528192/commits/4653c84dc890f645c7db6a3554fe6c443c69fffc
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/applicationinsights/default.nix     | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/applicationinsights/default.nix b/pkgs/development/python-modules/applicationinsights/default.nix
index 7c437f2f9de9..04fe4b8f5d4c 100644
--- a/pkgs/development/python-modules/applicationinsights/default.nix
+++ b/pkgs/development/python-modules/applicationinsights/default.nix
@@ -6,24 +6,26 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   version = "0.11.10";
   pyproject = true;
   pname = "applicationinsights";
 
   src = fetchPypi {
-    inherit pname version;
-    sha256 = "0b761f3ef0680acf4731906dfc1807faa6f2a57168ae74592db0084a6099f7b3";
+    inherit (finalAttrs) pname version;
+    hash = "sha256-C3YfPvBoCs9HMZBt/BgH+qbypXFornRZLbAISmCZ97M=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [ portalocker ];
 
+  pythonImportsCheck = [ "applicationinsights" ];
+
   meta = {
     description = "This project extends the Application Insights API surface to support Python";
     homepage = "https://github.com/Microsoft/ApplicationInsights-Python";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
