From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pgformatter: use compound license
Date: Sat, 09 May 2026 20:23:22 +0000
Message-ID: <518491.patch.6542dad56758@nixpkgs.nixlore.dev>
In-Reply-To: <518491@nixpkgs.nixlore.dev>
References: <518491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518491/commits/6542dad56758616566be463eecef02bd4949591a
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgformatter/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pg/pgformatter/package.nix b/pkgs/by-name/pg/pgformatter/package.nix
index ffce37761ff8..3833cf85004f 100644
--- a/pkgs/by-name/pg/pgformatter/package.nix
+++ b/pkgs/by-name/pg/pgformatter/package.nix
@@ -54,10 +54,12 @@ perlPackages.buildPerlPackage rec {
       thunze
       mfairley
     ];
-    license = [
-      lib.licenses.postgresql
-      lib.licenses.artistic2
-    ];
+    license =
+      with lib.licenses;
+      AND [
+        postgresql
+        artistic2
+      ];
     mainProgram = "pg_format";
   };
 }
