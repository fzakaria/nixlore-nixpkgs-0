From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.devialet: migrate to finalAttrs
Date: Sat, 28 Nov 2026 09:01:30 +0000
Message-ID: <594508.patch.5604005d9a3a@nixpkgs.nixlore.dev>
In-Reply-To: <594508@nixpkgs.nixlore.dev>
References: <594508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594508/commits/5604005d9a3a02feee9e36c3094b4402147360c5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/devialet/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/devialet/default.nix b/pkgs/development/python-modules/devialet/default.nix
index fbdf130e6e78..cbf7cbaf67e1 100644
--- a/pkgs/development/python-modules/devialet/default.nix
+++ b/pkgs/development/python-modules/devialet/default.nix
@@ -7,7 +7,7 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "devialet";
   version = "1.6.0";
   pyproject = true;
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "fwestenberg";
     repo = "devialet";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-5SOaVPSl3pmCV3t6687e+pjTrOrWV5RiOMW06WYDFaQ=";
   };
 
@@ -34,8 +34,8 @@ buildPythonPackage rec {
   meta = {
     description = "Library to interact with the Devialet API";
     homepage = "https://github.com/fwestenberg/devialet";
-    changelog = "https://github.com/fwestenberg/devialet/releases/tag/${src.tag}";
+    changelog = "https://github.com/fwestenberg/devialet/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
