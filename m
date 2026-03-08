From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.rich-tables: mark as broken depending on multimethod.version
Date: Sun, 08 Mar 2026 00:40:50 +0000
Message-ID: <497752.patch.014bcabed201@nixpkgs.nixlore.dev>
In-Reply-To: <497752@nixpkgs.nixlore.dev>
References: <497752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497752/commits/014bcabed2012a3b6264a201ce59ad1b6678a28a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rich-tables/default.nix            | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/rich-tables/default.nix b/pkgs/development/python-modules/rich-tables/default.nix
index 2c7d29b51316..cdf9331a4125 100644
--- a/pkgs/development/python-modules/rich-tables/default.nix
+++ b/pkgs/development/python-modules/rich-tables/default.nix
@@ -46,10 +46,6 @@ buildPythonPackage {
     ];
   };
 
-  pythonRelaxDeps = [
-    "multimethod"
-  ];
-
   pythonImportsCheck = [
     "rich_tables"
   ];
@@ -62,5 +58,12 @@ buildPythonPackage {
       lib.maintainers._9999years
     ];
     mainProgram = "table";
+    # Putting "multimethod" in `pythonRelaxDeps` makes this package build, but
+    # it breaks dependent packages like `beetcamp` that depend on
+    # `rich-tables`. The following upstream issue asks upstream to support
+    # multimethod>=2:
+    #
+    # https://github.com/snejus/rich-tables/issues/10:
+    broken = lib.versionAtLeast multimethod.version "2";
   };
 }
