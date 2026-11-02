From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bold: update upstream to Codeberg
Date: Mon, 02 Nov 2026 16:47:40 +0000
Message-ID: <582307.patch.4ae09ac20b1b@nixpkgs.nixlore.dev>
In-Reply-To: <582307@nixpkgs.nixlore.dev>
References: <582307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582307/commits/4ae09ac20b1bffbfa5ca4b0f52a0e185bd2a72aa
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bold/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/bo/bold/package.nix b/pkgs/by-name/bo/bold/package.nix
index 405fd0972745..381fd3ebdf2e 100644
--- a/pkgs/by-name/bo/bold/package.nix
+++ b/pkgs/by-name/bo/bold/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  fetchFromCodeberg,
   callPackage,
   zig_0_14,
   versionCheckHook,
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "bold";
   version = "0.2.0";
 
-  src = fetchFromGitHub {
+  src = fetchFromCodeberg {
     owner = "kubkon";
     repo = "bold";
     tag = "v${finalAttrs.version}";
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     # Correct version
     (fetchpatch {
-      url = "https://github.com/kubkon/bold/commit/e8a3245b1f03ea8ba7136d76807400610c068bac.patch";
+      url = "https://codeberg.org/kubkon/bold/commit/e8a3245b1f03ea8ba7136d76807400610c068bac.patch";
       hash = "sha256-UdicLUoH7ApnKxoI91hDcuO/NSINLkxb2h9sA9NShfw=";
     })
   ];
@@ -49,8 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Drop-in replacement for Apple system linker ld";
-    homepage = "https://github.com/kubkon/bold";
-    changelog = "https://github.com/kubkon/bold/releases/tag/v${finalAttrs.version}";
+    homepage = "https://codeberg.org/kubkon/bold";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ DimitarNestorov ];
     platforms = lib.platforms.darwin;
