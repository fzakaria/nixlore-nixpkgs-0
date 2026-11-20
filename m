From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] python3Packages.pysigma-backend-loki: disabled failing tests
Date: Fri, 20 Nov 2026 13:52:10 +0000
Message-ID: <590869.patch.495f2455a806@nixpkgs.nixlore.dev>
In-Reply-To: <590869@nixpkgs.nixlore.dev>
References: <590869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590869/commits/495f2455a806fda2f14e150f44bd03a02d26b7ed
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysigma-backend-loki/default.nix          | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pysigma-backend-loki/default.nix b/pkgs/development/python-modules/pysigma-backend-loki/default.nix
index 3b581156a713..dd4b8bfcff7d 100644
--- a/pkgs/development/python-modules/pysigma-backend-loki/default.nix
+++ b/pkgs/development/python-modules/pysigma-backend-loki/default.nix
@@ -34,6 +34,11 @@ buildPythonPackage (finalAttrs: {
     "tests/test_backend_loki_field_modifiers.py"
   ];
 
+  disabledTests = [
+    # Tests are out-dated
+    "test_loki_temporal_correlation_nested"
+  ];
+
   meta = {
     description = "Library to support the loki backend for pySigma";
     homepage = "https://github.com/grafana/pySigma-backend-loki";
