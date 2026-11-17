From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] argonaut: 2.17.2 -> 2.20.0
Date: Tue, 17 Nov 2026 09:25:17 +0000
Message-ID: <589418.patch.65bca7af655a@nixpkgs.nixlore.dev>
In-Reply-To: <589418@nixpkgs.nixlore.dev>
References: <589418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589418/commits/65bca7af655aa45f069ee24d5269c04ab3cf4747
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/darksworm/argonaut/compare/refs/tags/v2.17.2...v2.20.0

Changelog: https://github.com/darksworm/argonaut/releases/tag/v2.20.0
---
 pkgs/by-name/ar/argonaut/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/argonaut/package.nix b/pkgs/by-name/ar/argonaut/package.nix
index cd0c4ec5686e..7902e628ba75 100644
--- a/pkgs/by-name/ar/argonaut/package.nix
+++ b/pkgs/by-name/ar/argonaut/package.nix
@@ -4,17 +4,19 @@
   fetchFromGitHub,
   testers,
   versionCheckHook,
+  git,
+  writableTmpDirAsHomeHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "argonaut";
-  version = "2.17.2";
+  version = "2.20.0";
 
   src = fetchFromGitHub {
     owner = "darksworm";
     repo = "argonaut";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zx/9dpnrOTVVv3Fif//w7agqWtoKo00YrltlJn6axAs=";
+    hash = "sha256-RW3GoIwlySQixarsFy5jVejzl7WP7oB9lRmH+OD6SAQ=";
   };
 
   vendorHash = "sha256-b9Xq7CTEvdwtNtgF9PRKp2HkVNzxm6z+yCmH5ny9Hfc=";
@@ -30,6 +32,11 @@ buildGoModule (finalAttrs: {
 
   doCheck = true;
 
+  nativeCheckInputs = [
+    git
+    writableTmpDirAsHomeHook
+  ];
+
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
