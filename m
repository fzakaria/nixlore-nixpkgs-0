From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ripser: fix license
Date: Wed, 07 Oct 2026 09:32:52 +0000
Message-ID: <571234.patch.50755d85ae87@nixpkgs.nixlore.dev>
In-Reply-To: <571234@nixpkgs.nixlore.dev>
References: <571234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571234/commits/50755d85ae87ec9b49d074d6baee69f71aee0d70
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/ri/ripser/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ri/ripser/package.nix b/pkgs/by-name/ri/ripser/package.nix
index 0246723e5882..67ebcc82a29f 100644
--- a/pkgs/by-name/ri/ripser/package.nix
+++ b/pkgs/by-name/ri/ripser/package.nix
@@ -55,7 +55,17 @@ stdenv.mkDerivation {
     description = "Lean C++ code for the computation of Vietoris–Rips persistence barcodes";
     mainProgram = "ripser";
     homepage = "https://github.com/Ripser/ripser";
-    license = lib.licenses.lgpl3;
+    license =
+      with lib.licenses;
+      AND [
+        mit
+        {
+          fullName = "Ripser extra clause";
+          url = "https://github.com/Ripser/ripser/blob/v${version}/CONTRIBUTING.txt";
+          licenseType = "simple";
+          free = true;
+        }
+      ];
     maintainers = with lib.maintainers; [ erikryb ];
     platforms = lib.platforms.linux;
   };
