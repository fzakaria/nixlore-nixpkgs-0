From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mask: 0.11.6 -> 0.11.7
Date: Sun, 11 Jan 2026 13:00:43 +0000
Message-ID: <479018.patch.5a56dad8f2d5@nixpkgs.nixlore.dev>
In-Reply-To: <479018@nixpkgs.nixlore.dev>
References: <479018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479018/commits/5a56dad8f2d5cf318954d6c4ea661cc33bb4310d
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jacobdeichert/mask/blob/mask/0.11.7/CHANGELOG.md
Diff: https://github.com/jacobdeichert/mask/compare/mask/0.11.6...mask/0.11.7
---
 pkgs/by-name/ma/mask/package.nix | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ma/mask/package.nix b/pkgs/by-name/ma/mask/package.nix
index a50c8d0246c3..6cd1458177c1 100644
--- a/pkgs/by-name/ma/mask/package.nix
+++ b/pkgs/by-name/ma/mask/package.nix
@@ -7,36 +7,43 @@
   nix-update-script,
 
   # tests
+  lua,
   nodejs,
-  python3,
   php,
+  python3,
   ruby,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mask";
-  version = "0.11.6";
+  version = "0.11.7";
 
   src = fetchFromGitHub {
     owner = "jacobdeichert";
     repo = "mask";
     tag = "mask/${finalAttrs.version}";
-    hash = "sha256-xGD23pso5iS+9dmfTMNtR6YqUqKnzJTzMl+OnRGpL3g=";
+    hash = "sha256-jz2x3Do+fqDHS7vNdnZsNOj36dRFt/khFaF/ztyKji8=";
   };
 
-  cargoHash = "sha256-JaYr6J3NOwVIHzGO4wLkke5O/T/9WUDENPgLP5Fwyhg=";
+  cargoHash = "sha256-HnRNg1/ZVWr6JRIsBf2kH9Xys7Hth4fMI12dClsPKv0=";
 
   preCheck = ''
     export PATH=$PATH:$PWD/target/${stdenv.hostPlatform.rust.rustcTarget}/$cargoBuildType
   '';
 
   nativeCheckInputs = [
+    lua
     nodejs
-    python3
     php
+    python3
     ruby
   ];
 
+  checkFlags = [
+    # requires swift which currently fails to build
+    "--skip=swift"
+  ];
+
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
@@ -48,8 +55,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/jacobdeichert/mask";
     changelog = "https://github.com/jacobdeichert/mask/blob/mask/${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      defelo
-    ];
+    maintainers = with lib.maintainers; [ defelo ];
   };
 })
