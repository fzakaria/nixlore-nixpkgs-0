From: "Jo" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.pocketsphinx: make use of compound licenses
Date: Tue, 21 Apr 2026 11:02:59 +0000
Message-ID: <512053.patch.acc3d57d7852@nixpkgs.nixlore.dev>
In-Reply-To: <512053@nixpkgs.nixlore.dev>
References: <512053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512053/commits/acc3d57d78526fcf07e8d312f7d2da42889ed5e7
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pocketsphinx/default.nix          | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pocketsphinx/default.nix b/pkgs/development/python-modules/pocketsphinx/default.nix
index c532ea90bb5b..2d907d7e3e44 100644
--- a/pkgs/development/python-modules/pocketsphinx/default.nix
+++ b/pkgs/development/python-modules/pocketsphinx/default.nix
@@ -44,11 +44,13 @@ buildPythonPackage rec {
     description = "Small speech recognizer";
     homepage = "https://github.com/cmusphinx/pocketsphinx";
     changelog = "https://github.com/cmusphinx/pocketsphinx/blob/v${version}/NEWS";
-    license = with lib.licenses; [
-      bsd2
-      bsd3
-      mit
-    ];
+    license =
+      with lib.licenses;
+      AND [
+        bsd2
+        bsd3
+        mit
+      ];
     maintainers = with lib.maintainers; [ jopejoe1 ];
   };
 }
