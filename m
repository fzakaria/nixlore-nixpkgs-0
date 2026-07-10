From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.types-pillow: migrate to pyproject
Date: Fri, 10 Jul 2026 14:13:05 +0000
Message-ID: <540362.patch.ddea34a987e7@nixpkgs.nixlore.dev>
In-Reply-To: <540362@nixpkgs.nixlore.dev>
References: <540362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540362/commits/ddea34a987e728766adda8b1060c28c275664d26
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-pillow/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/types-pillow/default.nix b/pkgs/development/python-modules/types-pillow/default.nix
index 2a637cce55d8..52085c5e25e5 100644
--- a/pkgs/development/python-modules/types-pillow/default.nix
+++ b/pkgs/development/python-modules/types-pillow/default.nix
@@ -2,12 +2,13 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "types-pillow";
   version = "10.2.0.20240822";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit version;
@@ -15,6 +16,8 @@ buildPythonPackage rec {
     hash = "sha256-VZ+1Ki75kcMm5KDSCsyzu2Onuo1A60k+DssDELpS8NM=";
   };
 
+  build-system = [ setuptools ];
+
   # Modules doesn't have tests
   doCheck = false;
 
