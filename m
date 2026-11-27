From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mmdoc: 0.26.0 -> 0.30.7
Date: Fri, 27 Nov 2026 21:41:46 +0000
Message-ID: <594351.patch.f870330c3ef1@nixpkgs.nixlore.dev>
In-Reply-To: <594351@nixpkgs.nixlore.dev>
References: <594351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594351/commits/f870330c3ef195c130c3c300826f09077ee3b117
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ryantm/mmdoc/releases/tag/0.30.7
Diff: https://github.com/ryantm/mmdoc/compare/0.26.0...0.30.7

Assisted-by: Antigravity (Gemini)
---
 pkgs/by-name/mm/mmdoc/package.nix | 29 +++++++++++++----------------
 1 file changed, 13 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/mm/mmdoc/package.nix b/pkgs/by-name/mm/mmdoc/package.nix
index a7d75880cdce..247971cc9094 100644
--- a/pkgs/by-name/mm/mmdoc/package.nix
+++ b/pkgs/by-name/mm/mmdoc/package.nix
@@ -2,43 +2,40 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  cmark-gfm,
-  xxd,
-  libfastjson,
-  libzip,
-  ninja,
   meson,
-  pkg-config,
+  ninja,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mmdoc";
-  version = "0.26.0";
+  version = "0.30.7";
 
   src = fetchFromGitHub {
     owner = "ryantm";
     repo = "mmdoc";
-    rev = finalAttrs.version;
-    hash = "sha256-UYEWntrJPt1CmS3yPb/zP6EznOvc7h9LrSpyGbtTnCc=";
+    tag = finalAttrs.version;
+    hash = "sha256-gKqVduAEjC/OOl8btGhrpvo7fK/zJyv6F5BdZyc+E/4=";
   };
 
   nativeBuildInputs = [
-    ninja
     meson
-    pkg-config
-    xxd
+    ninja
   ];
 
-  buildInputs = [
-    cmark-gfm
-    libfastjson
-    libzip
+  doCheck = true;
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
   ];
 
+  doInstallCheck = true;
+
   meta = {
     description = "Minimal Markdown Documentation";
     mainProgram = "mmdoc";
     homepage = "https://github.com/ryantm/mmdoc";
+    changelog = "https://github.com/ryantm/mmdoc/releases/tag/${finalAttrs.version}";
     license = lib.licenses.cc0;
     maintainers = with lib.maintainers; [ ryantm ];
     platforms = lib.platforms.unix;
