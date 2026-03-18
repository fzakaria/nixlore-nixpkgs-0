From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] pythpn3Packages.pkginfo2: modernize
Date: Wed, 18 Mar 2026 00:34:41 +0000
Message-ID: <500871.patch.f50d6f7acde9@nixpkgs.nixlore.dev>
In-Reply-To: <500871@nixpkgs.nixlore.dev>
References: <500871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500871/commits/f50d6f7acde977d0a9fe7776842d30492c5a4009
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pkginfo2/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pkginfo2/default.nix b/pkgs/development/python-modules/pkginfo2/default.nix
index 5eae7f423750..6cd382006eb2 100644
--- a/pkgs/development/python-modules/pkginfo2/default.nix
+++ b/pkgs/development/python-modules/pkginfo2/default.nix
@@ -6,15 +6,15 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pkginfo2";
   version = "30.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "nexB";
+    owner = "aboutcode-org";
     repo = "pkginfo2";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-M6fJbW1XCe+LKyjIupKnLmVkH582r1+AH44r9JA0Sxg=";
   };
 
@@ -41,10 +41,10 @@ buildPythonPackage rec {
 
   meta = {
     description = "Query metadatdata from sdists, bdists or installed packages";
-    homepage = "https://github.com/nexB/pkginfo2";
-    changelog = "https://github.com/aboutcode-org/pkginfo2/releases/tag/${src.tag}";
+    homepage = "https://github.com/aboutcode-org/pkginfo2";
+    changelog = "https://github.com/aboutcode-org/pkginfo2/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "pkginfo2";
   };
-}
+})
