From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pysunspec2: migrate to finalAttrs
Date: Fri, 05 Jun 2026 04:17:55 +0000
Message-ID: <528212.patch.6a6430d96b54@nixpkgs.nixlore.dev>
In-Reply-To: <528212@nixpkgs.nixlore.dev>
References: <528212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528212/commits/6a6430d96b54e6c50c0e64b5b3adbb810a04317f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysunspec2/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pysunspec2/default.nix b/pkgs/development/python-modules/pysunspec2/default.nix
index 34157111a5b4..b47c311c0fe8 100644
--- a/pkgs/development/python-modules/pysunspec2/default.nix
+++ b/pkgs/development/python-modules/pysunspec2/default.nix
@@ -8,7 +8,7 @@
   openpyxl,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAtrs: {
   pname = "pysunspec2";
   version = "1.3.6";
   pyproject = true;
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "sunspec";
     repo = "pysunspec2";
-    tag = "v${version}";
+    tag = "v${finalAtrs.version}";
     hash = "sha256-9VZy0QwMh9JK0DpECRMhF279lo125Dq1AUaa6gtHuV0=";
     fetchSubmodules = true;
   };
@@ -40,8 +40,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python library for interfacing with SunSpec devices";
     homepage = "https://github.com/sunspec/pysunspec2";
-    changelog = "https://github.com/sunspec/pysunspec2/releases/tag/${src.tag}";
+    changelog = "https://github.com/sunspec/pysunspec2/releases/tag/${finalAtrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = [ lib.maintainers.cheriimoya ];
   };
-}
+})
