From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dipc: 1.1.0 -> 1.2.0
Date: Thu, 03 Sep 2026 01:29:05 +0000
Message-ID: <559347.patch.213056323bf4@nixpkgs.nixlore.dev>
In-Reply-To: <559347@nixpkgs.nixlore.dev>
References: <559347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559347/commits/213056323bf43beb3ea7dd3e9933425b305bfc17
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refactored to use `finalAttrs` pattern
Switched to `tag` attrs instead of `rev`
Added Kanagawa theme patch
Added `versionCheckHook`
---
 pkgs/by-name/di/dipc/package.nix | 27 +++++++++++++++++++++------
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/di/dipc/package.nix b/pkgs/by-name/di/dipc/package.nix
index e5055ae9d055..cd2e483cc6a7 100644
--- a/pkgs/by-name/di/dipc/package.nix
+++ b/pkgs/by-name/di/dipc/package.nix
@@ -2,20 +2,35 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  fetchpatch,
+  versionCheckHook,
 }:
 
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dipc";
-  version = "1.1.0";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "doprz";
     repo = "dipc";
-    rev = "b111b8cb997e3337974f861f44a73b557fb3c294";
-    hash = "sha256-qP7LRwNIM92p5xQeuvQ03kwBM/HnRH+BniiKeYoihKw=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-sK4wyrEr1RCdug6uDjFQvMlZzrhPAcXi6yTiiWiPQcc=";
   };
 
-  cargoHash = "sha256-F6EYnkquvTsw4C7rl28Y1h9i9ChGccwZGkYSVrsEhVk=";
+  cargoHash = "sha256-BCJXROjsaztzv6HWi1+i2GYCoeEgdXbYrEjpEdUvGFg=";
+
+  patches = [
+    # TODO: Remove it once it goes to the next version (>1.2.0)
+    # feat(theme): add Kanagawa theme (#45)
+    (fetchpatch {
+      name = "kanagawa-theme";
+      url = "https://github.com/doprz/dipc/commit/e5a7d851117ccef1250f2a7999ab05dfd9538c53.patch";
+      hash = "sha256-OteBFaRT+HdDtWNe5nLaoIgNjapzNOdZfAttOA7G+2E=";
+    })
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
 
   meta = {
     description = "Convert your favorite images and wallpapers with your favorite color palettes/themes";
@@ -30,4 +45,4 @@ rustPlatform.buildRustPackage {
     ];
     mainProgram = "dipc";
   };
-}
+})
