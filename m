From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] miller: modernize
Date: Tue, 10 Nov 2026 09:36:48 +0000
Message-ID: <586019.patch.f2c86a6d66b6@nixpkgs.nixlore.dev>
In-Reply-To: <586019@nixpkgs.nixlore.dev>
References: <586019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586019/commits/f2c86a6d66b6397dc75e3e11318853c4de228b62
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/miller/package.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/mi/miller/package.nix b/pkgs/by-name/mi/miller/package.nix
index fcaf99d612fd..3d1209fa5a3c 100644
--- a/pkgs/by-name/mi/miller/package.nix
+++ b/pkgs/by-name/mi/miller/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   buildGoModule,
+  installShellFiles,
 }:
 
 buildGoModule (finalAttrs: {
@@ -11,8 +12,8 @@ buildGoModule (finalAttrs: {
   src = fetchFromGitHub {
     owner = "johnkerl";
     repo = "miller";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-VIdX7yO45jjaYApNCays4knwLIjRG8GNkWeNGXKIs6M=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-VIdX7yO45jjaYApNCays4knwLIjRG8GNkWeNGXKIs6M=";
   };
 
   outputs = [
@@ -22,16 +23,18 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-9ioeIPtEWmC3vY3rIPdRl3+0a2cKpH7VhmLVi7ioQK8=";
 
+  subPackages = [ "cmd/mlr" ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
   postInstall = ''
-    mkdir -p $man/share/man/man1
-    mv ./man/mlr.1 $man/share/man/man1
+    installManPage man/mlr.1
   '';
 
-  subPackages = [ "cmd/mlr" ];
-
   meta = {
+    changelog = "https://github.com/johnkerl/miller/releases/tag/${finalAttrs.src.tag}";
     description = "Like awk, sed, cut, join, and sort for data formats such as CSV, TSV, JSON, JSON Lines, and positionally-indexed";
-    homepage = "https://github.com/johnkerl/miller";
+    homepage = "https://miller.readthedocs.io/";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ mstarzyk ];
     mainProgram = "mlr";
