From: "Hernawan Faiz Abdillah" <hernawan.faiz.abdillah@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] phpactor: use single php param
Date: Wed, 23 Jul 2025 07:41:39 +0000
Message-ID: <427672.patch.03e6d9f7a00e@nixpkgs.nixlore.dev>
In-Reply-To: <427672@nixpkgs.nixlore.dev>
References: <427672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427672/commits/03e6d9f7a00ecb60eb415c06f30ad17e88be3a8f
X-GitHub-Login: Abdillah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phpactor/package.nix | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ph/phpactor/package.nix b/pkgs/by-name/ph/phpactor/package.nix
index 8ca40d912c7b..9469b0b3ec7d 100644
--- a/pkgs/by-name/ph/phpactor/package.nix
+++ b/pkgs/by-name/ph/phpactor/package.nix
@@ -3,14 +3,6 @@
   fetchFromGitHub,
   installShellFiles,
   php,
-  phpRuntime ? php.withExtensions (
-    { all, ... }:
-    with all;
-    [
-      mbstring
-      tokenizer
-    ]
-  ),
   versionCheckHook,
 }:
 
@@ -29,7 +21,14 @@ php.buildComposerProject2 (finalAttrs: {
 
   nativeBuildInputs = [ installShellFiles ];
 
-  php = phpRuntime;
+  php = php.withExtensions (
+    { all, enabled, ... }:
+    with all;
+    enabled ++ [
+      mbstring
+      tokenizer
+    ]
+  );
 
   postInstall = ''
     installShellCompletion --cmd phpactor \
