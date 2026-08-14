From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] glitchtip.glitchtip-rust: 0.3.0 -> 0.9.0
Date: Fri, 14 Aug 2026 00:48:58 +0000
Message-ID: <552485.patch.1f0fd9312778@nixpkgs.nixlore.dev>
In-Reply-To: <552485@nixpkgs.nixlore.dev>
References: <552485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552485/commits/1f0fd9312778ddec66bb64403d6430e844aa5b71
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/glitchtip/glitchtip-rust/-/compare/v0.3.0...v0.9.0

Changelog: https://gitlab.com/glitchtip/glitchtip-rust/-/tags/v0.3.1
Changelog: https://gitlab.com/glitchtip/glitchtip-rust/-/tags/v0.4.0
Changelog: https://gitlab.com/glitchtip/glitchtip-rust/-/tags/v0.5.0
Changelog: https://gitlab.com/glitchtip/glitchtip-rust/-/tags/v0.6.0
Changelog: https://gitlab.com/glitchtip/glitchtip-rust/-/tags/v0.6.1
Changelog: https://gitlab.com/glitchtip/glitchtip-rust/-/tags/v0.7.0
Changelog: https://gitlab.com/glitchtip/glitchtip-rust/-/tags/v0.8.0
Changelog: https://gitlab.com/glitchtip/glitchtip-rust/-/tags/v0.9.0
---
 pkgs/by-name/gl/glitchtip/glitchtip-rust.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gl/glitchtip/glitchtip-rust.nix b/pkgs/by-name/gl/glitchtip/glitchtip-rust.nix
index 455d00a4614a..49673167c3a3 100644
--- a/pkgs/by-name/gl/glitchtip/glitchtip-rust.nix
+++ b/pkgs/by-name/gl/glitchtip/glitchtip-rust.nix
@@ -1,25 +1,26 @@
 {
   lib,
   buildPythonPackage,
+  django-vpg,
   fetchFromGitLab,
   rustPlatform,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "glitchtip-rust";
-  version = "0.3.0";
+  version = "0.9.0";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "glitchtip";
     repo = "glitchtip-rust";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0FG+seIWqfyOG3JR0WF4ICnxMAPx9FO0JyFSB43CttU=";
+    hash = "sha256-XQoJJ3w1HTyOtzjnsU2OD2IkOMLUSvIf+9Xd0sF9s5E=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-14j7h4TgQhTE5oihnvjAxtGZhPajuTRD4Cga8xzN9Lg=";
+    hash = "sha256-vXRcONfyrHCjcdfjHjpauoRTgiqcHgkBsNIS6VDPWpo=";
   };
 
   nativeBuildInputs = [
@@ -27,6 +28,8 @@ buildPythonPackage (finalAttrs: {
     rustPlatform.maturinBuildHook
   ];
 
+  dependencies = [ django-vpg ];
+
   pythonImportsCheck = [ "gt_rust" ];
 
   meta = {
