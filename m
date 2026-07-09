From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hypothesis: fix build
Date: Thu, 09 Jul 2026 21:49:45 +0000
Message-ID: <540118.patch.bdd297d0ff90@nixpkgs.nixlore.dev>
In-Reply-To: <540118@nixpkgs.nixlore.dev>
References: <540118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540118/commits/bdd297d0ff90c2218927d14cbc33ff765ca7e8d6
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hypothesis/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/hypothesis/default.nix b/pkgs/development/python-modules/hypothesis/default.nix
index c47616ad37ae..6556709611a4 100644
--- a/pkgs/development/python-modules/hypothesis/default.nix
+++ b/pkgs/development/python-modules/hypothesis/default.nix
@@ -37,6 +37,7 @@ buildPythonPackage (finalAttrs: {
       pname
       version
       src
+      sourceRoot
       cargoRoot
       ;
     hash = "sha256-WEuCK1jpemnNpO+UxsfpdAkFLSM0v2WRjZr3qmSLBJI=";
@@ -91,7 +92,7 @@ buildPythonPackage (finalAttrs: {
   '';
 
   pytestFlags = [
-    "-o cache_dir=$TMPDIR/.pytest_cache"
+    "-p no:cacheprovider"
   ];
 
   enabledTestPaths = [ "tests/cover" ];
