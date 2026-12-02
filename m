From: "Jerryx0709" <hujerryx77@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pyphen: fix meta.license
Date: Wed, 02 Dec 2026 23:25:35 +0000
Message-ID: <596848.patch.14b223e9519e@nixpkgs.nixlore.dev>
In-Reply-To: <596848@nixpkgs.nixlore.dev>
References: <596848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596848/commits/14b223e9519ed55cb18c48874656a151d8ddda78
X-GitHub-Login: Jerryx0709
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyphen/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pyphen/default.nix b/pkgs/development/python-modules/pyphen/default.nix
index b9186df34394..902584db80c4 100644
--- a/pkgs/development/python-modules/pyphen/default.nix
+++ b/pkgs/development/python-modules/pyphen/default.nix
@@ -26,10 +26,12 @@ buildPythonPackage rec {
     description = "Module to hyphenate text";
     homepage = "https://github.com/Kozea/Pyphen";
     changelog = "https://github.com/Kozea/Pyphen/releases/tag/${version}";
-    license = with lib.licenses; [
-      gpl2
-      lgpl21
-      mpl20
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        gpl2Plus
+        lgpl21Plus
+        mpl11
+      ];
   };
 }
