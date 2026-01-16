From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.airos: migrate to finalAttrs
Date: Fri, 16 Jan 2026 18:33:37 +0000
Message-ID: <480777.patch.90f7a94c55b2@nixpkgs.nixlore.dev>
In-Reply-To: <480777@nixpkgs.nixlore.dev>
References: <480777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480777/commits/90f7a94c55b2d2b124501f49ebb696a891232f1d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/airos/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/airos/default.nix b/pkgs/development/python-modules/airos/default.nix
index 08cd9e2bff49..821e77483f54 100644
--- a/pkgs/development/python-modules/airos/default.nix
+++ b/pkgs/development/python-modules/airos/default.nix
@@ -12,7 +12,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "airos";
   version = "0.6.2";
   pyproject = true;
@@ -22,7 +22,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "CoMPaTech";
     repo = "python-airos";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-tzdWcqXi0dcTKNAdhTOGz89spf+29qORjyyBGB/eD8U=";
   };
 
@@ -45,8 +45,8 @@ buildPythonPackage rec {
   meta = {
     description = "Ubiquity airOS module(s) for Python 3";
     homepage = "https://github.com/CoMPaTech/python-airos";
-    changelog = "https://github.com/CoMPaTech/python-airos/releases/tag/v${version}";
+    changelog = "https://github.com/CoMPaTech/python-airos/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.jamiemagee ];
   };
-}
+})
