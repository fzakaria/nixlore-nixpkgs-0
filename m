From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.cx-freeze: use sitePackages for python install path
Date: Mon, 26 Oct 2026 15:23:22 +0000
Message-ID: <579272.patch.52c6b579a337@nixpkgs.nixlore.dev>
In-Reply-To: <579272@nixpkgs.nixlore.dev>
References: <579272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579272/commits/52c6b579a337fabd2306beb60e465ee734553db9
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cx-freeze/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cx-freeze/default.nix b/pkgs/development/python-modules/cx-freeze/default.nix
index 1e0f96586424..dda78ff7bc75 100644
--- a/pkgs/development/python-modules/cx-freeze/default.nix
+++ b/pkgs/development/python-modules/cx-freeze/default.nix
@@ -92,7 +92,7 @@ buildPythonPackage rec {
     substituteInPlace tests/conftest.py \
       --replace-fail \
         "Path(pytest.__file__).parent.parent.relative_to(prefix).as_posix()" \
-        "'python/lib/python${lib.versions.majorMinor python.version}/site-packages/'"
+        "'python/${python.sitePackages}/'"
   '';
 
   disabledTests = [
