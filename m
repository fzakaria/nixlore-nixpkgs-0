From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/23] python313Packages.pysigma-backend-splunk: 1.1.3 -> 2.0.0
Date: Mon, 22 Dec 2025 19:31:12 +0000
Message-ID: <473396.patch.1c14d12196f8@nixpkgs.nixlore.dev>
In-Reply-To: <473396@nixpkgs.nixlore.dev>
References: <473396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473396/commits/1c14d12196f8ab520f159f68fe787b0348b3a295
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SigmaHQ/pySigma-backend-splunk/compare/v1.1.3...v2.0.0

Changelog: https://github.com/SigmaHQ/pySigma-backend-splunk/releases/tag/v2.0.0
---
 .../pysigma-backend-splunk/default.nix              | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pysigma-backend-splunk/default.nix b/pkgs/development/python-modules/pysigma-backend-splunk/default.nix
index f772be562eab..96c1fc63a332 100644
--- a/pkgs/development/python-modules/pysigma-backend-splunk/default.nix
+++ b/pkgs/development/python-modules/pysigma-backend-splunk/default.nix
@@ -6,21 +6,18 @@
   pysigma,
   pysigma-pipeline-sysmon,
   pytestCheckHook,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "pysigma-backend-splunk";
-  version = "1.1.3";
+  version = "2.0.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "SigmaHQ";
     repo = "pySigma-backend-splunk";
     tag = "v${version}";
-    hash = "sha256-zDv04yHYQP2ZKX9g4v7kR8l3OmAyvh7GtmmqjxPtFvI=";
+    hash = "sha256-SiEESeF0YqPYDAK3OUEkqSHmn4uM5LQrCLOHvOy26Io=";
   };
 
   nativeBuildInputs = [ poetry-core ];
@@ -37,8 +34,8 @@ buildPythonPackage rec {
   meta = {
     description = "Library to support Splunk for pySigma";
     homepage = "https://github.com/SigmaHQ/pySigma-backend-splunk";
-    changelog = "https://github.com/SigmaHQ/pySigma-backend-splunk/releases/tag/v${version}";
-    license = with lib.licenses; [ lgpl21Only ];
-    maintainers = with lib.maintainers; [ fab ];
+    changelog = "https://github.com/SigmaHQ/pySigma-backend-splunk/releases/tag/${src.tag}";
+    license = licenses.lgpl21Only;
+    maintainers = with maintainers; [ fab ];
   };
 }
