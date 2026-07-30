From: "Antoine Cotten" <hello@acotten.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gh-stack: 0.0.4 -> 0.1.0
Date: Thu, 30 Jul 2026 07:53:52 +0000
Message-ID: <547342.patch.7b2df5816fa0@nixpkgs.nixlore.dev>
In-Reply-To: <547342@nixpkgs.nixlore.dev>
References: <547342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547342/commits/7b2df5816fa0665ab19403e38b2b47be94293ee1
X-GitHub-Login: antoineco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/gh-stack/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gh/gh-stack/package.nix b/pkgs/by-name/gh/gh-stack/package.nix
index 15cced95ab26..2689ab44b85d 100644
--- a/pkgs/by-name/gh/gh-stack/package.nix
+++ b/pkgs/by-name/gh/gh-stack/package.nix
@@ -4,11 +4,12 @@
   buildGoModule,
   versionCheckHook,
   nix-update-script,
+  gitMinimal,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "gh-stack";
-  version = "0.0.4";
+  version = "0.1.0";
 
   __structuredAttrs = true;
 
@@ -16,10 +17,12 @@ buildGoModule (finalAttrs: {
     owner = "github";
     repo = "gh-stack";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sC8QQ4H2WsEVf4FjaWlPvMlVlVc3J6IVmdlqNbJ3M6I=";
+    hash = "sha256-48JkOeqbvHlCZ2u3LnwJymw55xMQWLTPJLDbV44clGI=";
   };
 
-  vendorHash = "sha256-JnuqORtdW+xz8pAGAFXdjRey8jCEj+miJiyfY7gzRSU=";
+  vendorHash = "sha256-0Xtr/MOpX4u5GnbRdNxKPA0GpSzi8PIbVc9MmP05De4=";
+
+  nativeCheckInputs = [ gitMinimal ];
 
   ldflags = [
     "-s"
