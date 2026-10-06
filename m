From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] li-ri: fix license
Date: Tue, 06 Oct 2026 20:42:48 +0000
Message-ID: <571042.patch.424694c7d968@nixpkgs.nixlore.dev>
In-Reply-To: <571042@nixpkgs.nixlore.dev>
References: <571042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571042/commits/424694c7d9682b95319ee47e497ac2d04222d113
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/li/li-ri/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/li/li-ri/package.nix b/pkgs/by-name/li/li-ri/package.nix
index a678f57b5621..4bf910b9d396 100644
--- a/pkgs/by-name/li/li-ri/package.nix
+++ b/pkgs/by-name/li/li-ri/package.nix
@@ -44,15 +44,15 @@ stdenv.mkDerivation (finalAttrs: {
       marcin-serwin
     ];
     platforms = with lib.platforms; linux;
-    license = with lib.licenses; [
-      # Code
-      gpl2Only
-      # or
-      gpl3Only
-
-      # Metadata
-      cc0
-    ];
+    license =
+      with lib.licenses;
+      AND [
+        (OR [
+          gpl2Only
+          gpl2Plus
+        ])
+        cc0
+      ];
     mainProgram = "Li-ri";
   };
 })
