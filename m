From: "Hernawan Faiz Abdillah" <hernawan.faiz.abdillah@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] phpactor: add custom php package for runtime
Date: Wed, 23 Jul 2025 07:41:38 +0000
Message-ID: <427672.patch.eae129c36b5b@nixpkgs.nixlore.dev>
In-Reply-To: <427672@nixpkgs.nixlore.dev>
References: <427672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427672/commits/eae129c36b5ba3bf3826167192efc5e5174da302
X-GitHub-Login: Abdillah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phpactor/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ph/phpactor/package.nix b/pkgs/by-name/ph/phpactor/package.nix
index dc21ef689e72..8ca40d912c7b 100644
--- a/pkgs/by-name/ph/phpactor/package.nix
+++ b/pkgs/by-name/ph/phpactor/package.nix
@@ -3,6 +3,14 @@
   fetchFromGitHub,
   installShellFiles,
   php,
+  phpRuntime ? php.withExtensions (
+    { all, ... }:
+    with all;
+    [
+      mbstring
+      tokenizer
+    ]
+  ),
   versionCheckHook,
 }:
 
@@ -21,14 +29,7 @@ php.buildComposerProject2 (finalAttrs: {
 
   nativeBuildInputs = [ installShellFiles ];
 
-  php = php.withExtensions (
-    { all, ... }:
-    with all;
-    [
-      mbstring
-      tokenizer
-    ]
-  );
+  php = phpRuntime;
 
   postInstall = ''
     installShellCompletion --cmd phpactor \
