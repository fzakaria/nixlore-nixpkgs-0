From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] trevorspray: migrate to finalAttrs
Date: Thu, 05 Feb 2026 02:23:09 +0000
Message-ID: <487105.patch.4e57cf7c7770@nixpkgs.nixlore.dev>
In-Reply-To: <487105@nixpkgs.nixlore.dev>
References: <487105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487105/commits/4e57cf7c7770def6bdcfaf6256451eb79653c2f7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trevorspray/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/trevorspray/package.nix b/pkgs/by-name/tr/trevorspray/package.nix
index 15ac8725a687..a610eacd5aae 100644
--- a/pkgs/by-name/tr/trevorspray/package.nix
+++ b/pkgs/by-name/tr/trevorspray/package.nix
@@ -4,13 +4,13 @@
   fetchPypi,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "trevorspray";
   version = "2.4.0";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-t6F86JzKLS6f+TN9iMUjqZJkS+ccNRsYa99Mdl2BYwQ=";
   };
 
@@ -34,4 +34,4 @@ python3.pkgs.buildPythonApplication rec {
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "trevorspray";
   };
-}
+})
