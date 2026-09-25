From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.donut-shellcode: restrict to x86 and x64
Date: Fri, 25 Sep 2026 20:36:11 +0000
Message-ID: <566950.patch.85957cfb70f2@nixpkgs.nixlore.dev>
In-Reply-To: <566950@nixpkgs.nixlore.dev>
References: <566950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566950/commits/85957cfb70f21dce23fa0c0ad774c2cefe056018
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/donut-shellcode/default.nix           | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/donut-shellcode/default.nix b/pkgs/development/python-modules/donut-shellcode/default.nix
index 118ffa80a5b2..e2d2593ce311 100644
--- a/pkgs/development/python-modules/donut-shellcode/default.nix
+++ b/pkgs/development/python-modules/donut-shellcode/default.nix
@@ -5,7 +5,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "donut-shellcode";
   version = "1.1";
   pyproject = true;
@@ -13,7 +13,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "TheWover";
     repo = "donut";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-gKa7ngq2+r4EYRdwH9AWnJodJjCdppzKch4Ve/4ZPhk=";
   };
 
@@ -27,8 +27,9 @@ buildPythonPackage rec {
   meta = {
     description = "Module to generate x86, x64, or AMD64+x86 position-independent shellcode";
     homepage = "https://github.com/TheWover/donut";
-    changelog = "https://github.com/TheWover/donut/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/TheWover/donut/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    platforms = with lib.platforms; i686 ++ x86_64;
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
