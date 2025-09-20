From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zstandard: 0.23.0 -> 0.25.0
Date: Sat, 20 Sep 2025 02:28:36 +0000
Message-ID: <444502.patch.8d394053a55e@nixpkgs.nixlore.dev>
In-Reply-To: <444502@nixpkgs.nixlore.dev>
References: <444502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444502/commits/8d394053a55e31d7c99428a2e72e6a32b849906d
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
- https://github.com/indygreg/python-zstandard/releases/tag/0.24.0
- https://github.com/indygreg/python-zstandard/releases/tag/0.25.0

Things done:

- Version bump from 0.23.0 to 0.25.0.
- Removed `postPatch` phase that is no longer required.
---
 pkgs/development/python-modules/zstandard/default.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/zstandard/default.nix b/pkgs/development/python-modules/zstandard/default.nix
index 4b38b8406c2e..51a114753374 100644
--- a/pkgs/development/python-modules/zstandard/default.nix
+++ b/pkgs/development/python-modules/zstandard/default.nix
@@ -11,20 +11,14 @@
 
 buildPythonPackage rec {
   pname = "zstandard";
-  version = "0.23.0";
+  version = "0.25.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-stjGLQjnJV9o96dAuuhbPJuOVGa6qcv39X8c3grGvAk=";
+    hash = "sha256-dxPhF50WLPXHkG2oduwsy5w6ncvf/vDMf3DDZnogXws=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "setuptools<69.0.0" "setuptools" \
-      --replace-fail "cffi==" "cffi>="
-  '';
-
   build-system = [
     cffi
     setuptools
