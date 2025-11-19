From: "Nils Alex" <nils@famalex.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopass: 1.15.18 -> 1.16.0
Date: Wed, 19 Nov 2025 14:26:40 +0000
Message-ID: <463202.patch.b36dfb3161a3@nixpkgs.nixlore.dev>
In-Reply-To: <463202@nixpkgs.nixlore.dev>
References: <463202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463202/commits/b36dfb3161a3897488b625a9a8ccf931cfb454b8
X-GitHub-Login: nilsalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gopass/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/security/gopass/default.nix b/pkgs/tools/security/gopass/default.nix
index c10aabed38aa..1e5cdadde472 100644
--- a/pkgs/tools/security/gopass/default.nix
+++ b/pkgs/tools/security/gopass/default.nix
@@ -28,7 +28,7 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "gopass";
-  version = "1.15.18";
+  version = "1.16.0";
 
   nativeBuildInputs = [
     installShellFiles
@@ -39,10 +39,10 @@ buildGoModule (finalAttrs: {
     owner = "gopasspw";
     repo = "gopass";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0vAZfcI/cUS/+x9clX9dV1q9yPOP3ZYPrn7hLPaYy/U=";
+    hash = "sha256-JBa/PhVj0cKr9Btz9KzhGgsL4APAfZ/ixHGHWzd2TfA=";
   };
 
-  vendorHash = "sha256-HH0VU/JdRbpLK4pp2WOewXmv7Slu35iC2tFZ1TYWn5s=";
+  vendorHash = "sha256-ebnnnAD7SQJrSVOPborHUWd8ThOstIgihEIUjrnCztQ=";
 
   subPackages = [ "." ];
 
@@ -71,7 +71,10 @@ buildGoModule (finalAttrs: {
   '';
 
   doInstallCheck = true;
-  nativeInstallCheckInputs = [ versionCheckHook ];
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    gitMinimal
+  ];
   versionCheckProgramArg = "--version";
 
   passthru = {
