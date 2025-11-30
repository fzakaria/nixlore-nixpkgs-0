From: "Sylvain Fankhauser" <sephi@nibelheim.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.taxi 6.3.1 -> 6.3.2
Date: Sun, 30 Nov 2025 22:38:59 +0000
Message-ID: <466679.patch.5ad8fb2efd1f@nixpkgs.nixlore.dev>
In-Reply-To: <466679@nixpkgs.nixlore.dev>
References: <466679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466679/commits/5ad8fb2efd1fb276dda4be3b67c94de850f0e90a
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/taxi/default.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/taxi/default.nix b/pkgs/development/python-modules/taxi/default.nix
index 2bc58cc9599e..667667a62c85 100644
--- a/pkgs/development/python-modules/taxi/default.nix
+++ b/pkgs/development/python-modules/taxi/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "taxi";
-  version = "6.3.1";
+  version = "6.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sephii";
     repo = "taxi";
     rev = version;
-    hash = "sha256-QB88RpgzrQy7DGeRdMHC2SV5Esp/r5LZtlaY5C8vJxw=";
+    hash = "sha256-zhBjULAPd1rGvTMdy7TJ3XoDDMGnoL6fyZFTVIHDvDI=";
   };
 
   build-system = [ flit-core ];
@@ -35,13 +35,6 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "taxi" ];
 
-  # Broken by the update of `click` from version 8.1.8 -> 8.2.1 in
-  # https://github.com/NixOS/nixpkgs/pull/448189.
-  disabledTests = [
-    "test_ignore_date_error_week_day"
-    "test_ignore_date_error_previous_day"
-  ];
-
   meta = with lib; {
     homepage = "https://github.com/sephii/taxi/";
     description = "Timesheeting made easy";
