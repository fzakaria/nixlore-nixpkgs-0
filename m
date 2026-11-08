From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] fzf-make: fix build with sys libs, modernize
Date: Sun, 08 Nov 2026 14:10:24 +0000
Message-ID: <584958.patch.a016a9fe5715@nixpkgs.nixlore.dev>
In-Reply-To: <584958@nixpkgs.nixlore.dev>
References: <584958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584958/commits/a016a9fe5715ef1c22a8366c28b1f9930972df7b
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/fz/fzf-make/package.nix | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fz/fzf-make/package.nix b/pkgs/by-name/fz/fzf-make/package.nix
index 466151439a83..84b5c9a45d30 100644
--- a/pkgs/by-name/fz/fzf-make/package.nix
+++ b/pkgs/by-name/fz/fzf-make/package.nix
@@ -3,6 +3,9 @@
   rustPlatform,
   fetchFromGitHub,
   makeBinaryWrapper,
+  pkg-config,
+  oniguruma,
+  versionCheckHook,
   runtimeShell,
   bat,
   gnugrep,
@@ -13,6 +16,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fzf-make";
   version = "0.76.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "kyu08";
     repo = "fzf-make";
@@ -22,7 +27,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-W0DAhQC9Fe4Tk+9mMZrIBQRyVhHSUHWg51LHSJ/h2HA=";
 
-  nativeBuildInputs = [ makeBinaryWrapper ];
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    pkg-config
+  ];
+
+  buildInputs = [ oniguruma ];
 
   postInstall = ''
     wrapProgram $out/bin/fzf-make \
@@ -36,10 +46,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
       }
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     description = "Fuzzy finder for Makefile";
-    inherit (finalAttrs.src.meta) homepage;
-    changelog = "https://github.com/kyu08/fzf-make/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/kyu08/fzf-make";
+    changelog = "https://github.com/kyu08/fzf-make/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       sigmanificient
