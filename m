From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.betacode: modernize
Date: Sat, 06 Jun 2026 09:28:52 +0000
Message-ID: <528732.patch.2bf3a1c66608@nixpkgs.nixlore.dev>
In-Reply-To: <528732@nixpkgs.nixlore.dev>
References: <528732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528732/commits/2bf3a1c66608a026e2d3978033e202e49642ebf1
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/betacode/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/betacode/default.nix b/pkgs/development/python-modules/betacode/default.nix
index 080098c13eb1..2a78d4e55025 100644
--- a/pkgs/development/python-modules/betacode/default.nix
+++ b/pkgs/development/python-modules/betacode/default.nix
@@ -6,23 +6,27 @@
   isPy3k,
   lib,
 }:
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "betacode";
   version = "1.0";
   pyproject = true;
+
+  __structuredAttrs = true;
+
   src = fetchPypi {
-    inherit pname version;
-    sha256 = "0s84kd9vblbjz61q7zchx64a6hmdqb4lillna5ryh0g9ij76g6r5";
+    inherit (finalAttrs) pname version;
+    hash = "sha256-JZtnjozpAehzUZbSSMnCrUKjiOmQ/YOD+XLRtVObBGk=";
   };
   build-system = [ setuptools ];
   preBuild = "echo > README.rst";
   # setup.py uses a python3 os.path.join
   disabled = !isPy3k;
   dependencies = [ pygtrie ];
+  pythonImportsCheck = [ "betacode" ];
   meta = {
     homepage = "https://github.com/matgrioni/betacode";
     description = "Small python package to flexibly convert from betacode to unicode and back";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ kmein ];
   };
-}
+})
