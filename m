From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python3Packages.rich-tables: use finalAttrs
Date: Sun, 19 Apr 2026 12:36:07 +0000
Message-ID: <511378.patch.b1a3472f535d@nixpkgs.nixlore.dev>
In-Reply-To: <511378@nixpkgs.nixlore.dev>
References: <511378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511378/commits/b1a3472f535db83dd16e5bf924a047536e919cd0
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rich-tables/default.nix            | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/rich-tables/default.nix b/pkgs/development/python-modules/rich-tables/default.nix
index 2c7d29b51316..966421a7ccf6 100644
--- a/pkgs/development/python-modules/rich-tables/default.nix
+++ b/pkgs/development/python-modules/rich-tables/default.nix
@@ -12,17 +12,14 @@
   typing-extensions,
   rgbxy ? null,
 }:
-let
-  version = "0.8.0";
-in
-buildPythonPackage {
+buildPythonPackage (finalAttrs: {
   pname = "rich-tables";
-  inherit version;
+  version = "0.8.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "rich_tables";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-MN8QH6kLyogbcQ0VE9U034cwSFnaFDB2/Rnvy1DYyl4=";
   };
 
@@ -63,4 +60,4 @@ buildPythonPackage {
     ];
     mainProgram = "table";
   };
-}
+})
