From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.bumps: apply finalAttrs and __structuredAttrs
Date: Mon, 19 Oct 2026 22:52:24 +0000
Message-ID: <576155.patch.9366e7c6274b@nixpkgs.nixlore.dev>
In-Reply-To: <576155@nixpkgs.nixlore.dev>
References: <576155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576155/commits/9366e7c6274b103ca2b9495be3bca0472dc603a0
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bumps/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/bumps/default.nix b/pkgs/development/python-modules/bumps/default.nix
index 9f8ecd304356..321914eb59ea 100644
--- a/pkgs/development/python-modules/bumps/default.nix
+++ b/pkgs/development/python-modules/bumps/default.nix
@@ -18,13 +18,14 @@
   versioningit,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "bumps";
   version = "1.0.5";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-mpfKnzG8TV364kE7VmWa2Rzc0/6mZOmMvczPEHEDqjo=";
   };
 
@@ -62,8 +63,8 @@ buildPythonPackage rec {
     description = "Data fitting with bayesian uncertainty analysis";
     mainProgram = "bumps";
     homepage = "https://bumps.readthedocs.io/";
-    changelog = "https://github.com/bumps/bumps/releases/tag/v${version}";
+    changelog = "https://github.com/bumps/bumps/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.publicDomain;
     maintainers = with lib.maintainers; [ rprospero ];
   };
-}
+})
