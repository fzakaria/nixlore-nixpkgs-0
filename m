From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "pyroaring: Override Cython version for tests/build"
Date: Wed, 17 Sep 2025 16:35:21 +0000
Message-ID: <443801.patch.bc6ab16c90ef@nixpkgs.nixlore.dev>
In-Reply-To: <443801@nixpkgs.nixlore.dev>
References: <443801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443801/commits/bc6ab16c90efb8aeb9c34fbbc375f2c66aeae39d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyroaring/default.nix | 11 +----------
 1 file changed, 1 insertion(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/pyroaring/default.nix b/pkgs/development/python-modules/pyroaring/default.nix
index a059892de83c..a0ee27e8a5d4 100644
--- a/pkgs/development/python-modules/pyroaring/default.nix
+++ b/pkgs/development/python-modules/pyroaring/default.nix
@@ -26,16 +26,7 @@ buildPythonPackage rec {
   '';
 
   build-system = [
-    (cython.overrideAttrs (rec {
-      name = "cython";
-      version = "3.0.12";
-      src = fetchFromGitHub {
-        owner = "cython";
-        repo = "cython";
-        tag = version;
-        hash = "sha256-clJXjQb6rVECirKRUGX0vD5a6LILzPwNo7+6KKYs2pI=";
-      };
-    }))
+    cython
     setuptools
   ];
 
