From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] shaderc: add versionCheckHook
Date: Tue, 06 Jan 2026 15:20:02 +0000
Message-ID: <477464.patch.4f24c25cdffc@nixpkgs.nixlore.dev>
In-Reply-To: <477464@nixpkgs.nixlore.dev>
References: <477464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477464/commits/4f24c25cdffc0faf850a67003efb545b046aa664
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shaderc/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/sh/shaderc/package.nix b/pkgs/by-name/sh/shaderc/package.nix
index 40f66f9e0e64..8e60f4868256 100644
--- a/pkgs/by-name/sh/shaderc/package.nix
+++ b/pkgs/by-name/sh/shaderc/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   replaceVars,
+  versionCheckHook,
   cmake,
   python3,
   darwin,
@@ -63,10 +64,17 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [ "-DSHADERC_SKIP_TESTS=ON" ];
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
   meta = {
     description = "Collection of tools, libraries and tests for shader compilation";
     inherit (finalAttrs.src.meta) homepage;
     license = lib.licenses.asl20;
     platforms = lib.platforms.all;
+    mainProgram = "glslc";
   };
 })
