From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] offpunk: cleanup
Date: Sun, 15 Mar 2026 05:57:41 +0000
Message-ID: <500000.patch.30734854cf28@nixpkgs.nixlore.dev>
In-Reply-To: <500000@nixpkgs.nixlore.dev>
References: <500000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500000/commits/30734854cf2852f7dab1bbd52375f315f9cd1fdb
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/of/offpunk/package.nix | 26 ++++++++++++++++++--------
 1 file changed, 18 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/of/offpunk/package.nix b/pkgs/by-name/of/offpunk/package.nix
index 3f7ae02f4e36..607b7dc92ffa 100644
--- a/pkgs/by-name/of/offpunk/package.nix
+++ b/pkgs/by-name/of/offpunk/package.nix
@@ -1,14 +1,13 @@
 {
-  lib,
-  python3Packages,
   fetchFromSourcehut,
   file,
   gettext,
   installShellFiles,
   less,
-  offpunk,
-  testers,
+  lib,
+  python3Packages,
   timg,
+  versionCheckHook,
   xdg-utils,
   xsel,
 }:
@@ -21,7 +20,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   src = fetchFromSourcehut {
     owner = "~lioploum";
     repo = "offpunk";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-RwigItHVNsgq6k3O8YrSMFBaZMJwJSzB6dfnNiYsefY=";
   };
 
@@ -66,11 +65,22 @@ python3Packages.buildPythonApplication (finalAttrs: {
     installManPage man/*.1
   '';
 
-  passthru.tests.version = testers.testVersion { package = offpunk; };
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
 
   meta = {
-    description = "Command-line and offline-first smolnet browser/feed reader";
-    homepage = finalAttrs.src.meta.homepage;
+    changelog = "https://git.sr.ht/~lioploum/offpunk/tree/v${finalAttrs.version}/item/CHANGELOG";
+    description = "CLI and offline-first smolnet browser/feed reader";
+    longDescription = ''
+      Offpunk allows you to browse the Web, Gemini, Gopher and
+      subscribe to RSS feeds without leaving your terminal and while
+      being offline.
+
+      The goal of Offpunk is to be able to synchronise your content
+      once (a day, a week, a month) and then browse/organise it while
+      staying disconnected.
+    '';
+    homepage = "https://offpunk.net";
     license = lib.licenses.agpl3Plus;
     mainProgram = "offpunk";
     maintainers = with lib.maintainers; [ DamienCassou ];
