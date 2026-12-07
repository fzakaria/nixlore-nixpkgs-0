From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] autotrace: 0.31.11 -> 0.31.14
Date: Mon, 07 Dec 2026 21:49:58 +0000
Message-ID: <598948.patch.e8c10d7c977f@nixpkgs.nixlore.dev>
In-Reply-To: <598948@nixpkgs.nixlore.dev>
References: <598948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598948/commits/e8c10d7c977f8103f969fcdc697326cd5db84b4f
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch to finalAttrs, add versionCheckHook and changelog.

Assisted-by: Claude Code
---
 pkgs/by-name/au/autotrace/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/au/autotrace/package.nix b/pkgs/by-name/au/autotrace/package.nix
index 371c71f810a4..7f3843b0f70b 100644
--- a/pkgs/by-name/au/autotrace/package.nix
+++ b/pkgs/by-name/au/autotrace/package.nix
@@ -11,17 +11,18 @@
   imagemagick,
   libpng,
   pstoedit,
+  versionCheckHook,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "autotrace";
-  version = "0.31.11";
+  version = "0.31.14";
 
   src = fetchFromGitHub {
     owner = "autotrace";
     repo = "autotrace";
-    tag = version;
-    hash = "sha256-M4a+/RbuAfH7i7Dbo8YA0I34VhChSu6UbM3a0aUj5qw=";
+    tag = finalAttrs.version;
+    hash = "sha256-0+4T/rZ619rkgZszYDTAsqy0GIQJGCNzsYckQ5+VG5w=";
   };
 
   nativeBuildInputs = [
@@ -38,12 +39,16 @@ stdenv.mkDerivation rec {
     pstoedit
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     homepage = "https://github.com/autotrace/autotrace";
+    changelog = "https://github.com/autotrace/autotrace/blob/${finalAttrs.src.tag}/NEWS";
     description = "Utility for converting bitmap into vector graphics";
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ kamadorueda ];
     license = lib.licenses.gpl2;
     mainProgram = "autotrace";
   };
-}
+})
