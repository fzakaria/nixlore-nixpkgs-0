From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "python313Packages.picosvg: disable failing tests"
Date: Wed, 25 Feb 2026 01:06:59 +0000
Message-ID: <493869.patch.cdbec1bd7336@nixpkgs.nixlore.dev>
In-Reply-To: <493869@nixpkgs.nixlore.dev>
References: <493869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493869/commits/cdbec1bd7336182d09e36c68c575cabf7ada35ed
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/picosvg/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/picosvg/default.nix b/pkgs/development/python-modules/picosvg/default.nix
index 6af46f01526d..0d4d98f8eae6 100644
--- a/pkgs/development/python-modules/picosvg/default.nix
+++ b/pkgs/development/python-modules/picosvg/default.nix
@@ -44,11 +44,6 @@ buildPythonPackage rec {
   # a few tests are failing on aarch64
   doCheck = !stdenv.hostPlatform.isAarch64;
 
-  disabledTests = [
-    # test fixtures need to be regenerated after skia-pathops update
-    "test_topicosvg"
-  ];
-
   meta = {
     description = "Tool to simplify SVGs";
     mainProgram = "picosvg";
