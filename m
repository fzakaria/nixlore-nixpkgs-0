From: "danielrousseaug" <danielrousseaug@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trufflehog: disable self-update without a wrapper flag
Date: Sun, 06 Dec 2026 23:22:02 +0000
Message-ID: <598500.patch.e270938efb54@nixpkgs.nixlore.dev>
In-Reply-To: <598500@nixpkgs.nixlore.dev>
References: <598500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598500/commits/e270938efb546d8b0f5a653abce17f6b676f2ce9
X-GitHub-Login: danielrousseaug
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/tr/trufflehog/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/tr/trufflehog/package.nix b/pkgs/by-name/tr/trufflehog/package.nix
index 17bec705c9c5..08fa5b82c35c 100644
--- a/pkgs/by-name/tr/trufflehog/package.nix
+++ b/pkgs/by-name/tr/trufflehog/package.nix
@@ -3,7 +3,6 @@
   fetchFromGitHub,
   buildGoModule,
   versionCheckHook,
-  makeWrapper,
 }:
 
 buildGoModule (finalAttrs: {
@@ -19,8 +18,6 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-B4ocfZFvRQIy3+Ve301HIbUFPSxdzvp+t/lSALc6gUU=";
 
-  nativeBuildInputs = [ makeWrapper ];
-
   proxyVendor = true;
 
   nativeInstallCheckInputs = [ versionCheckHook ];
@@ -31,13 +28,17 @@ buildGoModule (finalAttrs: {
     "-X=github.com/trufflesecurity/trufflehog/v3/pkg/version.BuildVersion=${finalAttrs.version}"
   ];
 
+  # Disable self-update without a wrapper flag, which breaks callers passing --no-update
+  postPatch = ''
+    substituteInPlace main.go \
+      --replace-fail 'if !*noUpdate {' 'if false {'
+  '';
+
   # Test cases run git clone and require network access
   doCheck = false;
 
   postInstall = ''
     rm $out/bin/{generate,snifftest}
-
-    wrapProgram $out/bin/trufflehog --add-flags --no-update
   '';
 
   doInstallCheck = true;
