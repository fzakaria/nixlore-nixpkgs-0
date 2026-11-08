From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] elfinfo: 1.2.2 -> 1.2.3
Date: Sun, 08 Nov 2026 09:04:23 +0000
Message-ID: <584873.patch.3044b5752a86@nixpkgs.nixlore.dev>
In-Reply-To: <584873@nixpkgs.nixlore.dev>
References: <584873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584873/commits/3044b5752a86db7f6f5b502a27ab7df1d9d2f906
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/el/elfinfo/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/el/elfinfo/package.nix b/pkgs/by-name/el/elfinfo/package.nix
index 22f75fe488b3..6b7af1946fba 100644
--- a/pkgs/by-name/el/elfinfo/package.nix
+++ b/pkgs/by-name/el/elfinfo/package.nix
@@ -2,26 +2,30 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "elfinfo";
-  version = "1.2.2";
+  version = "1.2.3";
 
   src = fetchFromGitHub {
     owner = "xyproto";
     repo = "elfinfo";
-    rev = finalAttrs.version;
-    sha256 = "sha256-HnjHOjanStqmDXnc6Z9w0beCMJFf/ndWbYxoDEaOws4=";
+    tag = "v${finalAttrs.version}";
+    sha256 = "sha256-8axP9DaTiJpQ9OHkqhZHPY5NDIuJfQYyDngMOEG4kkY=";
   };
 
   vendorHash = null;
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     description = "Small utility for showing information about ELF files";
     mainProgram = "elfinfo";
     homepage = "https://elfinfo.roboticoverlords.org/";
-    changelog = "https://github.com/xyproto/elfinfo/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/xyproto/elfinfo/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.bsd3;
     maintainers = [ ];
   };
