From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.rchitect: 0.4.10 -> 0.5.2
Date: Fri, 16 Oct 2026 06:11:57 +0000
Message-ID: <574718.patch.cfb5748d8e7c@nixpkgs.nixlore.dev>
In-Reply-To: <574718@nixpkgs.nixlore.dev>
References: <574718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574718/commits/cfb5748d8e7ccb5763429fb54c033422121aa531
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rchitect/default.nix            | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/rchitect/default.nix b/pkgs/development/python-modules/rchitect/default.nix
index 1dd16968b254..fb839bf21fc3 100644
--- a/pkgs/development/python-modules/rchitect/default.nix
+++ b/pkgs/development/python-modules/rchitect/default.nix
@@ -13,18 +13,20 @@
   six,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "rchitect";
-  version = "0.4.10";
+  version = "0.5.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "randy3k";
     repo = "rchitect";
-    tag = "v${version}";
-    hash = "sha256-CTXvca687RL1aFxf7jptcNIKPUcugzFdVTSyApcaWS4=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/p77OoEJWc7aME7itWkwZAHJW7sNEB1iAUwvbCis//U=";
   };
 
+  __structuredAttrs = true;
+
   postPatch = ''
     substituteInPlace setup.py \
       --replace '"pytest-runner"' ""
@@ -58,8 +60,8 @@ buildPythonPackage rec {
   meta = {
     description = "Interoperate R with Python";
     homepage = "https://github.com/randy3k/rchitect";
-    changelog = "https://github.com/randy3k/rchitect/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/randy3k/rchitect/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ savyajha ];
   };
-}
+})
