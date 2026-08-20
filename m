From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] little_boxes: modernize
Date: Thu, 20 Aug 2026 03:25:36 +0000
Message-ID: <554571.patch.9ffb8ab65680@nixpkgs.nixlore.dev>
In-Reply-To: <554571@nixpkgs.nixlore.dev>
References: <554571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554571/commits/9ffb8ab656805b7e0696aad9ddf8f0cd31502a84
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/li/little_boxes/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/little_boxes/package.nix b/pkgs/by-name/li/little_boxes/package.nix
index 691e964c1846..a31f46d20775 100644
--- a/pkgs/by-name/li/little_boxes/package.nix
+++ b/pkgs/by-name/li/little_boxes/package.nix
@@ -3,14 +3,15 @@
   rustPlatform,
   fetchFromGitHub,
   installShellFiles,
-  testers,
-  little_boxes,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "little_boxes";
   version = "1.12.1";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "giodamelio";
     repo = "little_boxes";
@@ -32,10 +33,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installShellCompletion --nushell $extrasPath/little_boxes.nu
   '';
 
-  passthru.tests.version = testers.testVersion {
-    package = little_boxes;
-    command = "little_boxes --version";
-  };
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
 
   meta = {
     description = "Add boxes are input text";
