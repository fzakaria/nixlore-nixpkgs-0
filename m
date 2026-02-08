From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] trivy: migrate to versionCheckHook
Date: Sun, 08 Feb 2026 20:34:15 +0000
Message-ID: <488450.patch.b765d82e7ecf@nixpkgs.nixlore.dev>
In-Reply-To: <488450@nixpkgs.nixlore.dev>
References: <488450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488450/commits/b765d82e7ecf8e983df88604f0a9fc6ad1bf84fa
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trivy/package.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/tr/trivy/package.nix b/pkgs/by-name/tr/trivy/package.nix
index 78f235cbc139..7946b892bab2 100644
--- a/pkgs/by-name/tr/trivy/package.nix
+++ b/pkgs/by-name/tr/trivy/package.nix
@@ -5,9 +5,9 @@
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
-  testers,
-  trivy,
+  versionCheckHook,
 }:
+
 buildGoModule (finalAttrs: {
   pname = "trivy";
   version = "0.69.0";
@@ -36,6 +36,8 @@ buildGoModule (finalAttrs: {
 
   nativeBuildInputs = [ installShellFiles ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   # Tests require network access
   doCheck = false;
 
@@ -48,12 +50,6 @@ buildGoModule (finalAttrs: {
 
   doInstallCheck = true;
 
-  passthru.tests.version = testers.testVersion {
-    package = trivy;
-    command = "trivy --version";
-    version = "Version: ${finalAttrs.version}";
-  };
-
   meta = {
     description = "Simple and comprehensive vulnerability scanner for containers, suitable for CI";
     homepage = "https://github.com/aquasecurity/trivy";
