From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-docutils: 0.22.3.20260223 -> 0.22.3.20260518
Date: Wed, 10 Jun 2026 20:46:44 +0000
Message-ID: <530509.patch.8400cadfab2f@nixpkgs.nixlore.dev>
In-Reply-To: <530509@nixpkgs.nixlore.dev>
References: <530509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530509/commits/8400cadfab2f9c6c8bc95fe51c24595fa0fad5ee
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/types-docutils/default.nix          | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-docutils/default.nix b/pkgs/development/python-modules/types-docutils/default.nix
index 81b5e5b4c172..80acde196439 100644
--- a/pkgs/development/python-modules/types-docutils/default.nix
+++ b/pkgs/development/python-modules/types-docutils/default.nix
@@ -7,17 +7,23 @@
 
 buildPythonPackage rec {
   pname = "types-docutils";
-  version = "0.22.3.20260223";
+  version = "0.22.3.20260518";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_docutils";
     inherit version;
-    hash = "sha256-6Q6Gjagt9hXqIhfPNt/zHwlmDaoV/A+VavU/icE2RQE=";
+    hash = "sha256-LEW6Y6msZCRjNTWbaP6cJ2ApJkmcm2fK7DeAdF9qre4=";
   };
 
   build-system = [ setuptools ];
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "'docutils-stubs' = [" "'*' = [" \
+      --replace-fail "setuptools>=82.0.1" "setuptools"
+  '';
+
   # Module doesn't have tests
   doCheck = false;
 
