From: "cleboost" <clement.balarot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gridcraft: 0.17.0 -> 0.19.1
Date: Fri, 13 Nov 2026 16:10:53 +0000
Message-ID: <587745.patch.0270e2fd0f1d@nixpkgs.nixlore.dev>
In-Reply-To: <587745@nixpkgs.nixlore.dev>
References: <587745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587745/commits/0270e2fd0f1d8b2c689636bb6dc908215659e833
X-GitHub-Login: Cleboost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gridcraft/package.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gr/gridcraft/package.nix b/pkgs/by-name/gr/gridcraft/package.nix
index 95f81389ee54..901a7c6b82db 100644
--- a/pkgs/by-name/gr/gridcraft/package.nix
+++ b/pkgs/by-name/gr/gridcraft/package.nix
@@ -35,7 +35,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gridcraft";
-  version = "0.17.0";
+  version = "0.19.1";
 
   __structuredAttrs = true;
 
@@ -43,10 +43,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "storytold";
     repo = "gridcraft";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-95YijEgD9A5DJpBTuPWpM8q3PasnLFChJOSICmtpRC4=";
+    hash = "sha256-/dkhjj+BcL/+b/psYpRdO/vEG0zpiAt5fpIqkG7WLMw=";
   };
 
-  cargoHash = "sha256-Mb3HBd3fquTqMYkJ6m+j/+V7Yx5zg2a2LU3b98QEab4=";
+  cargoHash = "sha256-vkNDu60fJy9GOqQSqZItees+XOmta1qB5x5ibm8nBuM=";
 
   env = {
     CRAFT_FONTS_DIR = craft-fonts;
@@ -75,6 +75,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--package=gridcraft-cli"
   ];
 
+  # apps/gridcraft-cli/tests/it/sandbox.rs (new in 0.19.x): confined-launcher tests
+  # hardcode FHS paths (/usr/bin/cat, …) and need host Landlock outside the Nix sandbox.
+  checkFlags = [
+    "--skip=sandbox::"
+  ];
+
   __darwinAllowLocalNetworking = true;
 
   nativeBuildInputs = [
@@ -111,7 +117,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
       lib.licenses.mit
       lib.licenses.asl20
     ];
-    maintainers = with lib.maintainers; [ sophronesis ];
+    maintainers = with lib.maintainers; [
+      cleboost
+      sophronesis
+    ];
     mainProgram = "gridcraft";
   };
 })
