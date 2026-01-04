From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/69] gcovr: use finalAttrs
Date: Sun, 04 Jan 2026 23:17:45 +0000
Message-ID: <476981.patch.3fa73c6755fe@nixpkgs.nixlore.dev>
In-Reply-To: <476981@nixpkgs.nixlore.dev>
References: <476981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476981/commits/3fa73c6755fef4dd1b1642f90b72c652bcd085e1
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gc/gcovr/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gc/gcovr/package.nix b/pkgs/by-name/gc/gcovr/package.nix
index d7efae7c4556..ff3c8f6789d5 100644
--- a/pkgs/by-name/gc/gcovr/package.nix
+++ b/pkgs/by-name/gc/gcovr/package.nix
@@ -7,7 +7,7 @@
   gitMinimal,
 }:
 
-python3Packages.buildPythonPackage rec {
+python3Packages.buildPythonPackage (finalAttrs: {
   pname = "gcovr";
   version = "8.4";
   pyproject = true;
@@ -17,7 +17,7 @@ python3Packages.buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "gcovr";
     repo = "gcovr";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-v3jNODYD9qa3mwttfuldhhIHrfR5LcsZ+WNWiOWb35E=";
   };
 
@@ -82,9 +82,9 @@ python3Packages.buildPythonPackage rec {
   meta = {
     description = "Python script for summarizing gcov data";
     homepage = "https://www.gcovr.com/";
-    changelog = "https://github.com/gcovr/gcovr/blob/${version}/CHANGELOG.rst";
+    changelog = "https://github.com/gcovr/gcovr/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
     license = lib.licenses.bsd0;
     maintainers = with lib.maintainers; [ sigmanificient ];
     mainProgram = "gcovr";
   };
-}
+})
