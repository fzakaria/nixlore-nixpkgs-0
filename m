From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] python3.pkgs.paddleocr: improve pyproject.toml substitution
Date: Thu, 01 Jan 2026 08:08:41 +0000
Message-ID: <475820.patch.a8012543cdc5@nixpkgs.nixlore.dev>
In-Reply-To: <475820@nixpkgs.nixlore.dev>
References: <475820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475820/commits/a8012543cdc59583f2c591ba9e27966e1f66351a
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make it more clear that this is setuptools that's unpinned.
---
 pkgs/development/python-modules/paddleocr/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/paddleocr/default.nix b/pkgs/development/python-modules/paddleocr/default.nix
index eeed50839f79..985907406cae 100644
--- a/pkgs/development/python-modules/paddleocr/default.nix
+++ b/pkgs/development/python-modules/paddleocr/default.nix
@@ -56,7 +56,7 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "==72.1.0" ""
+      --replace-fail "setuptools==72.1.0" "setuptools"
   '';
 
   build-system = [
