From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.sre-yield: migrate to pyproject
Date: Tue, 04 Aug 2026 16:07:39 +0000
Message-ID: <549193.patch.3c40c93a8265@nixpkgs.nixlore.dev>
In-Reply-To: <549193@nixpkgs.nixlore.dev>
References: <549193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549193/commits/3c40c93a82653cd8ccee6d5a03ce4bc72f82dd5e
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sre-yield/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sre-yield/default.nix b/pkgs/development/python-modules/sre-yield/default.nix
index c81e18c1df81..fa7b9e45826d 100644
--- a/pkgs/development/python-modules/sre-yield/default.nix
+++ b/pkgs/development/python-modules/sre-yield/default.nix
@@ -9,7 +9,7 @@
 buildPythonPackage (finalAttrs: {
   pname = "sre-yield";
   version = "1.2";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "sre_yield";
@@ -17,7 +17,7 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-6U8aKjy6//4dzRXB1U5AGhUX4FKqZMfTFk+I3HYde4o=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
   nativeCheckInputs = [ unittestCheckHook ];
 
