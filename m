From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] igrep: fix build with sys libs, modernize
Date: Sun, 08 Nov 2026 07:34:32 +0000
Message-ID: <584850.patch.513965a1e873@nixpkgs.nixlore.dev>
In-Reply-To: <584850@nixpkgs.nixlore.dev>
References: <584850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584850/commits/513965a1e873899a9d263bb7b95d58ab95f90e0a
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ig/igrep/package.nix | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ig/igrep/package.nix b/pkgs/by-name/ig/igrep/package.nix
index 0fbc3a6e0b2c..7d8f8a258698 100644
--- a/pkgs/by-name/ig/igrep/package.nix
+++ b/pkgs/by-name/ig/igrep/package.nix
@@ -2,32 +2,32 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
-  testers,
-  igrep,
+  pkg-config,
+  oniguruma,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "igrep";
   version = "1.3.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "konradsz";
     repo = "igrep";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-ZZhzBGLpzd9+rok+S/ypKpWXVzXaA1CnviC7LfgP/CU=";
   };
 
   cargoHash = "sha256-NZN9pB9McZkTlpGgAbxi8bwn+aRiPMymGmBLYBc6bmw=";
 
-  # Fix build with gcc 15
-  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+  nativeBuildInputs = [ pkg-config ];
 
-  passthru.tests = {
-    version = testers.testVersion {
-      package = igrep;
-      command = "ig --version";
-    };
-  };
+  buildInputs = [ oniguruma ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
 
   meta = {
     description = "Interactive Grep";
