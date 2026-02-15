From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.brax: finalAttrs + changelog
Date: Sun, 15 Feb 2026 21:49:50 +0000
Message-ID: <490836.patch.bb30d15acd75@nixpkgs.nixlore.dev>
In-Reply-To: <490836@nixpkgs.nixlore.dev>
References: <490836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490836/commits/bb30d15acd75407d199e534c93391638b994acf6
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/brax/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/brax/default.nix b/pkgs/development/python-modules/brax/default.nix
index ceb98d36be79..7c9544d79043 100644
--- a/pkgs/development/python-modules/brax/default.nix
+++ b/pkgs/development/python-modules/brax/default.nix
@@ -36,7 +36,7 @@
   transforms3d,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "brax";
   version = "0.14.1";
   pyproject = true;
@@ -44,7 +44,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "google";
     repo = "brax";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-08t5hYG9aAY1Adp2QO9vmkcH0fH09Dr213pfvdhAaGY=";
   };
 
@@ -105,9 +105,10 @@ buildPythonPackage rec {
   ];
 
   meta = {
+    changelog = "https://github.com/google/brax/blob/main/docs/release-notes/${finalAttrs.version}.md";
     description = "Massively parallel rigidbody physics simulation on accelerator hardware";
     homepage = "https://github.com/google/brax";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ nim65s ];
   };
-}
+})
