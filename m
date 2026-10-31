From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pyelectra: migrate to finalAttrs
Date: Sat, 31 Oct 2026 13:47:56 +0000
Message-ID: <581410.patch.b1cf9732756c@nixpkgs.nixlore.dev>
In-Reply-To: <581410@nixpkgs.nixlore.dev>
References: <581410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581410/commits/b1cf9732756cb7c5dc884576c16fb0f1d1acc541
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyelectra/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyelectra/default.nix b/pkgs/development/python-modules/pyelectra/default.nix
index 2e6f74509278..fac7be08981c 100644
--- a/pkgs/development/python-modules/pyelectra/default.nix
+++ b/pkgs/development/python-modules/pyelectra/default.nix
@@ -6,7 +6,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pyelectra";
   version = "1.2.14";
   pyproject = true;
@@ -14,7 +14,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "jafar-atili";
     repo = "pyelectra";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-Z07v5sj+HkTNA7DIHRBeYjJgSUy2k3R+3bbBFW9RrOE=";
   };
 
@@ -28,10 +28,10 @@ buildPythonPackage rec {
   doCheck = false;
 
   meta = {
-    changelog = "https://github.com/jafar-atili/pyElectra/releases/tag/${version}";
+    changelog = "https://github.com/jafar-atili/pyElectra/releases/tag/${finalAttrs.src.tag}";
     description = "Electra Smart Python Integration";
     homepage = "https://github.com/jafar-atili/pyelectra";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
-}
+})
