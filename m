From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] copyright-update: modernize
Date: Tue, 10 Nov 2026 03:22:37 +0000
Message-ID: <585889.patch.da2902b59de4@nixpkgs.nixlore.dev>
In-Reply-To: <585889@nixpkgs.nixlore.dev>
References: <585889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585889/commits/da2902b59de4b4d39ef1dde0584a9db9f73c2244
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/co/copyright-update/package.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/co/copyright-update/package.nix b/pkgs/by-name/co/copyright-update/package.nix
index 0ea30acf6339..da42a2a02a82 100644
--- a/pkgs/by-name/co/copyright-update/package.nix
+++ b/pkgs/by-name/co/copyright-update/package.nix
@@ -3,18 +3,21 @@
   stdenv,
   fetchFromGitHub,
   perl,
+  versionCheckHook,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "copyright-update";
   version = "2025.0404";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
-    name = "${pname}-${version}-src";
     owner = "jaalto";
     repo = "project--copyright-update";
-    rev = "release/${version}";
-    sha256 = "sha256-FeKWCgCDA77iJ/cWtfx6hXSyWxwmlkW4EidPxy1W9VY=";
+    tag = "release/${finalAttrs.version}";
+    hash = "sha256-FeKWCgCDA77iJ/cWtfx6hXSyWxwmlkW4EidPxy1W9VY=";
   };
 
   buildInputs = [ perl ];
@@ -24,12 +27,16 @@ stdenv.mkDerivation rec {
     "prefix=$(out)"
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     homepage = "https://github.com/jaalto/project--copyright-update";
+    changelog = "https://github.com/jaalto/project--copyright-update/blob/${finalAttrs.src.tag}/ChangeLog";
     description = "Updates the copyright information in a set of files";
     mainProgram = "copyright-update";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.all;
     maintainers = [ lib.maintainers.rycee ];
   };
-}
+})
