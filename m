From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] glslang: add throwing aliases for removed passthru packages
Date: Tue, 06 Jan 2026 11:21:29 +0000
Message-ID: <477412.patch.77ea24c32556@nixpkgs.nixlore.dev>
In-Reply-To: <477412@nixpkgs.nixlore.dev>
References: <477412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477412/commits/77ea24c325569e50ca9b17574e02d95ceda59260
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/gl/glslang/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/gl/glslang/package.nix b/pkgs/by-name/gl/glslang/package.nix
index 5eadb09b215f..b0fcf1bf56f5 100644
--- a/pkgs/by-name/gl/glslang/package.nix
+++ b/pkgs/by-name/gl/glslang/package.nix
@@ -6,6 +6,7 @@
   python3,
   spirv-headers,
   spirv-tools,
+  config,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "glslang";
@@ -45,6 +46,14 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s $bin/bin/glslang $bin/bin/glslangValidator
   '';
 
+  passthru = lib.optionalAttrs config.allowAliases {
+    # Added 2026-01-06, https://github.com/NixOS/nixpkgs/pull/477412
+    spirv-tools = throw "'glslang' no longer pins to specific 'spirv-tools'";
+
+    # Added 2026-01-06, https://github.com/NixOS/nixpkgs/pull/477412
+    spirv-headers = throw "'glslang' no longer pins to specific 'spirv-headers'";
+  };
+
   meta = {
     inherit (finalAttrs.src.meta) homepage;
     description = "Khronos reference front-end for GLSL and ESSL";
