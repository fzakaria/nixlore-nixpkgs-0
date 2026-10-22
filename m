From: "Justin Chen" <42143810+StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zsh-vi-mode: modernize and use stdenvNoCC
Date: Thu, 22 Oct 2026 11:34:02 +0000
Message-ID: <577296.patch.5ca7dff4299e@nixpkgs.nixlore.dev>
In-Reply-To: <577296@nixpkgs.nixlore.dev>
References: <577296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577296/commits/5ca7dff4299e16c9140e6594070496833df94482
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsh-vi-mode/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/zs/zsh-vi-mode/package.nix b/pkgs/by-name/zs/zsh-vi-mode/package.nix
index 37575a88b1bc..fd97462ac115 100644
--- a/pkgs/by-name/zs/zsh-vi-mode/package.nix
+++ b/pkgs/by-name/zs/zsh-vi-mode/package.nix
@@ -1,20 +1,21 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   fetchFromGitHub,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "zsh-vi-mode";
   version = "0.12.0";
 
   src = fetchFromGitHub {
     owner = "jeffreytse";
     repo = "zsh-vi-mode";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-EYr/jInRGZSDZj+QVAc9uLJdkKymx1tjuFBWgpsaCFw=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-EYr/jInRGZSDZj+QVAc9uLJdkKymx1tjuFBWgpsaCFw=";
   };
 
+  __structuredAttrs = true;
   strictDeps = true;
   dontBuild = true;
 
@@ -24,9 +25,10 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
+    description = "Better and friendly vi(vim) mode plugin for ZSH";
     homepage = "https://github.com/jeffreytse/zsh-vi-mode";
+    changelog = "https://github.com/jeffreytse/zsh-vi-mode/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    description = "Better and friendly vi(vim) mode plugin for ZSH";
     maintainers = with lib.maintainers; [
       kyleondy
       starryreverie
