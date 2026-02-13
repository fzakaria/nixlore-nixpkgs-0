From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitcs: 1.2.0 -> 1.2.1
Date: Fri, 13 Feb 2026 06:55:34 +0000
Message-ID: <490028.patch.21a863ec8176@nixpkgs.nixlore.dev>
In-Reply-To: <490028@nixpkgs.nixlore.dev>
References: <490028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490028/commits/21a863ec81769ea1b33441a64d722b17030275fe
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/gi/gitcs/package.nix | 30 ++++++++++++++++++++++--------
 1 file changed, 22 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/gi/gitcs/package.nix b/pkgs/by-name/gi/gitcs/package.nix
index f6edd628fb6f..fae3107e06a4 100644
--- a/pkgs/by-name/gi/gitcs/package.nix
+++ b/pkgs/by-name/gi/gitcs/package.nix
@@ -1,30 +1,44 @@
 {
   lib,
+  gitMinimal,
   buildGoModule,
   fetchFromGitHub,
+  writableTmpDirAsHomeHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "gitcs";
-  version = "1.2.0";
+  version = "1.2.1";
 
   src = fetchFromGitHub {
-    owner = "knbr13";
+    owner = "hrtsegv";
     repo = "gitcs";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-IyhVVRTKftZIzqMH5pBUMLPIk8bk0rVAxPKD6bABP68=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-eAza/ni8MYrve0YCTkleOyOXPWmH4CEh8j5L+78wzsQ=";
   };
 
-  vendorHash = "sha256-8yzPdVljnODOeI5yWh19BHsF4Pa9BWc49IwenMCVGZo=";
+  vendorHash = "sha256-bG0BaH8yYp8TUiK/7xvghB4T48LcBEvmF1uvY5eYkww=";
+
+  env.CGO_ENABLED = 0;
 
   ldflags = [ "-s" ];
 
+  nativeCheckInputs = [
+    gitMinimal
+    writableTmpDirAsHomeHook
+  ];
+
+  preCheck = ''
+    git config --global init.defaultBranch main
+    bash ./setup-test.sh
+  '';
+
   meta = {
+    changelog = "https://github.com/hrtsegv/gitcs/releases/tag/v${finalAttrs.version}";
     description = "Scan local git repositories and generate a visual contributions graph";
-    changelog = "https://github.com/knbr13/gitcs/releases/tag/v${finalAttrs.version}";
-    homepage = "https://github.com/knbr13/gitcs";
+    homepage = "https://github.com/hrtsegv/gitcs";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ phanirithvij ];
     mainProgram = "gitcs";
+    maintainers = with lib.maintainers; [ phanirithvij ];
   };
 })
