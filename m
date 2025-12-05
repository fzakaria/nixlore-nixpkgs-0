From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.aggdraw: add changelog to meta
Date: Fri, 05 Dec 2025 22:13:16 +0000
Message-ID: <468242.patch.e85208b935e1@nixpkgs.nixlore.dev>
In-Reply-To: <468242@nixpkgs.nixlore.dev>
References: <468242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468242/commits/e85208b935e19da47ba48c978168343803d15f07
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aggdraw/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/aggdraw/default.nix b/pkgs/development/python-modules/aggdraw/default.nix
index 0bf6cfbe6458..7e637fa6c461 100644
--- a/pkgs/development/python-modules/aggdraw/default.nix
+++ b/pkgs/development/python-modules/aggdraw/default.nix
@@ -15,16 +15,16 @@
 buildPythonPackage rec {
   pname = "aggdraw";
   version = "1.4.1";
-  format = "pyproject";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pytroll";
     repo = "aggdraw";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-rBasRGdlM6/NsUd8+KsgHoZMsWhAhneSWjTeZ/QQZZ8=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     packaging
     setuptools
     pkgconfig
@@ -49,6 +49,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "High quality drawing interface for PIL";
     homepage = "https://github.com/pytroll/aggdraw";
+    changelog = "https://github.com/pytroll/aggdraw/blob/${src.tag}CHANGELOG.md";
     license = licenses.mit;
     maintainers = with maintainers; [ onny ];
   };
