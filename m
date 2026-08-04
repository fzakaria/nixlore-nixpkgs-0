From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.emsutil: 0.8.3 -> 0.8.3-unstable-2026-08-03
Date: Tue, 04 Aug 2026 08:37:40 +0000
Message-ID: <549062.patch.0b4df11b6f4f@nixpkgs.nixlore.dev>
In-Reply-To: <549062@nixpkgs.nixlore.dev>
References: <549062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549062/commits/0b4df11b6f4f2705b2b871b164bf5cda92b1c6b0
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream added a license to the project, so we're updating to unstable
until they make a new release.
---
 pkgs/development/python-modules/emsutil/default.nix | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/emsutil/default.nix b/pkgs/development/python-modules/emsutil/default.nix
index 4d5f8328a0fe..c33ac5646c7b 100644
--- a/pkgs/development/python-modules/emsutil/default.nix
+++ b/pkgs/development/python-modules/emsutil/default.nix
@@ -18,15 +18,15 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "emsutil";
-  version = "0.8.3";
+  version = "0.8.3-unstable-2026-08-03";
   pyproject = true;
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "FennisRobert";
     repo = "emsutil";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-Ca+nhaa9pMMsNy5p9Yg17bVJgFPPTnBFgz8vTFLCjVU=";
+    rev = "18449659ca374ba84f02709a0d245b6bebb8ddb6";
+    hash = "sha256-9kyEBNKKP9Dz6s1svzq6C3ow27jV+zwz2M82gJndZsg=";
   };
 
   build-system = [
@@ -54,12 +54,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Utilities for the EMerge software suite";
     homepage = "https://github.com/FennisRobert/emsutil";
-    license =
-      with lib.licenses;
-      AND [
-        cc0 # src/emsutil/lib.py
-        unfree # FIXME: https://github.com/FennisRobert/emsutil/issues/1
-      ];
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ eljamm ];
     teams = with lib.teams; [ ngi ];
   };
