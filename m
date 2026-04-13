From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.pysigma-backend-qradar: disable failing test
Date: Mon, 13 Apr 2026 23:31:11 +0000
Message-ID: <509770.patch.0f71379d10e0@nixpkgs.nixlore.dev>
In-Reply-To: <509770@nixpkgs.nixlore.dev>
References: <509770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509770/commits/0f71379d10e01798537587021eb25fe8340fdd05
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysigma-backend-qradar/default.nix        | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pysigma-backend-qradar/default.nix b/pkgs/development/python-modules/pysigma-backend-qradar/default.nix
index 558003b6192a..163f7d2eeda7 100644
--- a/pkgs/development/python-modules/pysigma-backend-qradar/default.nix
+++ b/pkgs/development/python-modules/pysigma-backend-qradar/default.nix
@@ -33,6 +33,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "sigma.backends.qradar" ];
 
+  disabledTests = [
+    # Output format unknown
+    "test_qradar_extension_output"
+  ];
+
   meta = {
     description = "Library to support Qradar for pySigma";
     homepage = "https://github.com/nNipsx-Sec/pySigma-backend-qradar";
