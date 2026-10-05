From: "Filippo-Galli" <filippo.galli.cr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.pyro-ppl: 1.9.1 -> 1.9.2
Date: Mon, 05 Oct 2026 10:50:07 +0000
Message-ID: <570459.patch.d2ab52779ba0@nixpkgs.nixlore.dev>
In-Reply-To: <570459@nixpkgs.nixlore.dev>
References: <570459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570459/commits/d2ab52779ba02c42baea4d0fab541e28a7c8267c
X-GitHub-Login: Filippo-Galli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added also finalAttrs
Supercedes: https://github.com/NixOS/nixpkgs/pull/570220
---
 .../python-modules/pyro-ppl/default.nix            | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pyro-ppl/default.nix b/pkgs/development/python-modules/pyro-ppl/default.nix
index 4e3e864340d4..1e008665fd3a 100644
--- a/pkgs/development/python-modules/pyro-ppl/default.nix
+++ b/pkgs/development/python-modules/pyro-ppl/default.nix
@@ -21,16 +21,16 @@
   wget,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyro-ppl";
-  version = "1.9.1";
+  version = "1.9.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyro-ppl";
     repo = "pyro";
-    tag = version;
-    hash = "sha256-Dvbl/80EGoGWGhWYVIf/xjovUJG1+3WtpMH+lx1oB2E=";
+    tag = finalAttrs.version;
+    hash = "sha256-P33neKtdBoIjKjv8KvoECOtlyaLEyb1spDwyGhPAVHk=";
   };
 
   build-system = [ setuptools ];
@@ -55,12 +55,10 @@ buildPythonPackage rec {
       scikit-learn
       seaborn
       scipy
-      # visdom
       wget
     ];
   };
 
-  # pyro not shipping tests do simple smoke test instead
   doCheck = false;
 
   pythonImportsCheck = [
@@ -73,11 +71,11 @@ buildPythonPackage rec {
   meta = {
     description = "Library for probabilistic modeling and inference";
     homepage = "http://pyro.ai";
-    changelog = "https://github.com/pyro-ppl/pyro/releases/tag/${version}";
+    changelog = "https://github.com/pyro-ppl/pyro/releases/tag/${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       teh
       georgewhewell
     ];
   };
-}
+})
