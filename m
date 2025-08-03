From: "Marc Jakobi" <marc.jakobi@tiko.energy>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] tmux-sessionizer: use versionCheckHook
Date: Sun, 03 Aug 2025 12:35:30 +0000
Message-ID: <430621.patch.a91823e83339@nixpkgs.nixlore.dev>
In-Reply-To: <430621@nixpkgs.nixlore.dev>
References: <430621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430621/commits/a91823e83339fcf571b2b5efea0a9fbc668b8cc8
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tm/tmux-sessionizer/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/tm/tmux-sessionizer/package.nix b/pkgs/by-name/tm/tmux-sessionizer/package.nix
index 45dd3160795f..725c8e0a430f 100644
--- a/pkgs/by-name/tm/tmux-sessionizer/package.nix
+++ b/pkgs/by-name/tm/tmux-sessionizer/package.nix
@@ -5,8 +5,7 @@
   pkg-config,
   rustPlatform,
   stdenv,
-  testers,
-  tmux-sessionizer,
+  versionCheckHook,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tmux-sessionizer";
@@ -21,10 +20,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-gIsqHbCmfYs1c3LPNbE4zLVjzU3GJ4MeHMt0DC5sS3c=";
 
-  passthru.tests.version = testers.testVersion {
-    package = tmux-sessionizer;
-    version = finalAttrs.version;
-  };
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
 
   nativeBuildInputs = [
     pkg-config
