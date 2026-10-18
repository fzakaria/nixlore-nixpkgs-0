From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.atom: modernize
Date: Sun, 18 Oct 2026 06:38:09 +0000
Message-ID: <575507.patch.33b771bdfcdf@nixpkgs.nixlore.dev>
In-Reply-To: <575507@nixpkgs.nixlore.dev>
References: <575507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575507/commits/33b771bdfcdfdba574a44fee42a64d7b2b173763
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/atom/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/atom/default.nix b/pkgs/development/python-modules/atom/default.nix
index 45c780a168d3..a5f11fe20cd1 100644
--- a/pkgs/development/python-modules/atom/default.nix
+++ b/pkgs/development/python-modules/atom/default.nix
@@ -7,7 +7,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "atom";
   version = "0.13.0";
   pyproject = true;
@@ -15,11 +15,11 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "nucleic";
     repo = "atom";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-AwrzCd0kRiEeWnh5ywMYzFmcqzlOpiknfu17gQRU8hg=";
   };
 
-  nativeBuildInputs = [ setuptools-scm ];
+  build-system = [ setuptools-scm ];
 
   buildInputs = [ cppy ];
 
@@ -34,7 +34,7 @@ buildPythonPackage rec {
   meta = {
     description = "Memory efficient Python objects";
     homepage = "https://github.com/nucleic/atom";
-    changelog = "https://github.com/nucleic/atom/releases/tag/${version}";
+    changelog = "https://github.com/nucleic/atom/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
   };
-}
+})
