From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.starlette-compress: only use brotlicffi with PyPy
Date: Thu, 08 Jan 2026 13:46:01 +0000
Message-ID: <478067.patch.d210d8337c22@nixpkgs.nixlore.dev>
In-Reply-To: <478067@nixpkgs.nixlore.dev>
References: <478067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478067/commits/d210d8337c2256ad453d5e84f156a2ca1ebe9693
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/starlette-compress/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/starlette-compress/default.nix b/pkgs/development/python-modules/starlette-compress/default.nix
index 35c5b0756b4d..5a2badcf6781 100644
--- a/pkgs/development/python-modules/starlette-compress/default.nix
+++ b/pkgs/development/python-modules/starlette-compress/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   hatchling,
+  isPyPy,
   brotli,
   brotlicffi,
   starlette,
@@ -27,8 +28,7 @@ buildPythonPackage rec {
   build-system = [ hatchling ];
 
   dependencies = [
-    brotli
-    brotlicffi
+    (if isPyPy then brotlicffi else brotli)
     starlette
     zstandard
   ];
