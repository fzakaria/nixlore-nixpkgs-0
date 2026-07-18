From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mitm6: migrate to finalAttrs
Date: Sat, 18 Jul 2026 11:04:10 +0000
Message-ID: <543197.patch.205455cc7c6d@nixpkgs.nixlore.dev>
In-Reply-To: <543197@nixpkgs.nixlore.dev>
References: <543197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543197/commits/205455cc7c6dc7e344639fc6822f5a7fdceb8922
X-GitHub-Login: dimkauzh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mitm6/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mitm6/package.nix b/pkgs/by-name/mi/mitm6/package.nix
index 651587d6113a..849e4c2cb122 100644
--- a/pkgs/by-name/mi/mitm6/package.nix
+++ b/pkgs/by-name/mi/mitm6/package.nix
@@ -4,13 +4,13 @@
   python3,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "mitm6";
   version = "0.3.0";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-g+eFcJdgP7CQ6ntN17guJa4LdkGIb91mr/NKRPIukP8=";
   };
 
@@ -34,4 +34,4 @@ python3.pkgs.buildPythonApplication rec {
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "mitm6";
   };
-}
+})
