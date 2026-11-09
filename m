From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] glslang: add cmakeConfigModules/hasCmakeConfigModules
Date: Mon, 09 Nov 2026 16:53:41 +0000
Message-ID: <585575.patch.fe45b67cef2b@nixpkgs.nixlore.dev>
In-Reply-To: <585575@nixpkgs.nixlore.dev>
References: <585575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585575/commits/fe45b67cef2b6f972f63a7c4d9a845f3f2801a99
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glslang/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/gl/glslang/package.nix b/pkgs/by-name/gl/glslang/package.nix
index ea9567401817..0e01d755adaf 100644
--- a/pkgs/by-name/gl/glslang/package.nix
+++ b/pkgs/by-name/gl/glslang/package.nix
@@ -9,6 +9,7 @@
   spirv-headers,
   spirv-tools,
   config,
+  testers,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "glslang";
@@ -76,6 +77,9 @@ stdenv.mkDerivation (finalAttrs: {
 
     # Added 2026-01-06, https://github.com/NixOS/nixpkgs/pull/477412
     spirv-headers = throw "'glslang' no longer pins to specific 'spirv-headers'";
+    tests.cmake-config = testers.hasCmakeConfigModules {
+      package = finalAttrs.finalPackage;
+    };
   };
 
   __structuredAttrs = true;
@@ -87,5 +91,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.asl20;
     platforms = lib.platforms.unix;
     maintainers = [ lib.maintainers.ralith ];
+    cmakeConfigModules = [ "glslang" ];
   };
 })
