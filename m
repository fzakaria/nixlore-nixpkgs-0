From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.simanneal: migrate to pyproject
Date: Fri, 10 Jul 2026 07:59:32 +0000
Message-ID: <540240.patch.fbca1d01f0ba@nixpkgs.nixlore.dev>
In-Reply-To: <540240@nixpkgs.nixlore.dev>
References: <540240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540240/commits/fbca1d01f0ba115b8ad86e50946b44795d8e0858
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/simanneal/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/simanneal/default.nix b/pkgs/development/python-modules/simanneal/default.nix
index ebface191aaf..c12584a3d02f 100644
--- a/pkgs/development/python-modules/simanneal/default.nix
+++ b/pkgs/development/python-modules/simanneal/default.nix
@@ -2,13 +2,14 @@
   lib,
   fetchFromGitHub,
   buildPythonPackage,
+  setuptools,
   pytest,
 }:
 
 buildPythonPackage rec {
   pname = "simanneal";
   version = "0.5.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "perrygeo";
@@ -17,6 +18,8 @@ buildPythonPackage rec {
     hash = "sha256-yKZHkrf6fM0WsHczIEK5Kxusz5dSBgydK3fLu1nDyvk=";
   };
 
+  build-system = [ setuptools ];
+
   nativeCheckInputs = [ pytest ];
   checkPhase = "pytest tests";
 
