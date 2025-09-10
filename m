From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tenere: 0.11.2-unstable-2024-12-05 -> 0.11.3
Date: Wed, 10 Sep 2025 13:33:58 +0000
Message-ID: <441773.patch.3431802785b0@nixpkgs.nixlore.dev>
In-Reply-To: <441773@nixpkgs.nixlore.dev>
References: <441773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441773/commits/3431802785b06a63c7dbd2edee43b62be0a063dc
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tenere/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/te/tenere/package.nix b/pkgs/by-name/te/tenere/package.nix
index 34d83eccc62d..6fd0be23e28f 100644
--- a/pkgs/by-name/te/tenere/package.nix
+++ b/pkgs/by-name/te/tenere/package.nix
@@ -3,25 +3,25 @@
   rustPlatform,
   fetchFromGitHub,
 }:
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tenere";
-  version = "0.11.2-unstable-2024-12-05";
+  version = "0.11.3";
   src = fetchFromGitHub {
     owner = "pythops";
     repo = "tenere";
-    rev = "0f3181ab23066aa69aa4fec387a7e16578078179";
-    hash = "sha256-HKPCX0bmXkB3LwvgE1li3dlWTgpW5CXuWZNq3mFY6FY=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-iuGsDSdlNL3xc9qtMOdte1mzjmWZHieKGLHDi3XLg2g=";
   };
 
-  cargoHash = "sha256-vwnMfY8xYrH3pWl8YMb7Jedu1gEOcAKPChClboJJSsw=";
+  cargoHash = "sha256-okIn32IA6ZizfS2XjHxq8cPRIZzvZ4kIz1NI0X72Tfs=";
 
   requiredSystemFeatures = [ "big-parallel" ]; # for fat LTO from upstream
 
   meta = {
     description = "Terminal interface for large language models (LLMs)";
     homepage = "https://github.com/pythops/tenere";
-    license = lib.licenses.gpl3Only;
+    license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ ob7 ];
     mainProgram = "tenere";
   };
-}
+})
