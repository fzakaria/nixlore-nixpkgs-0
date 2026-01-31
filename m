From: "MithicSpirit" <rpc01234@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] girara: 0.4.5 -> 2026.02.04
Date: Sat, 31 Jan 2026 08:29:55 +0000
Message-ID: <485577.patch.e72b05a3c453@nixpkgs.nixlore.dev>
In-Reply-To: <485577@nixpkgs.nixlore.dev>
References: <485577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485577/commits/e72b05a3c453dd7c400d1057c59d1d17a003962c
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pwmt/girara/compare/0.4.5...2026.02.04

Also adds `passthru.updateScript`.
---
 pkgs/by-name/gi/girara/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gi/girara/package.nix b/pkgs/by-name/gi/girara/package.nix
index 5a85ec08d7bb..67182f5ee5cf 100644
--- a/pkgs/by-name/gi/girara/package.nix
+++ b/pkgs/by-name/gi/girara/package.nix
@@ -15,11 +15,12 @@
   json-glib,
   libintl,
   zathura,
+  gitUpdater,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "girara";
-  version = "0.4.5";
+  version = "2026.02.04";
 
   outputs = [
     "out"
@@ -30,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "pwmt";
     repo = "girara";
     tag = finalAttrs.version;
-    hash = "sha256-XjRmGgljlkvxwcbPmA9ZFAPAjbClSQDdmQU/GFeLLxI=";
+    hash = "sha256-wTVgldfo8pWdY244nNldiogioijv/k32w1A8pEqOTRE=";
   };
 
   nativeBuildInputs = [
@@ -74,8 +75,11 @@ stdenv.mkDerivation (finalAttrs: {
       meson test --print-errorlogs
   '';
 
-  passthru.tests = {
-    inherit zathura;
+  passthru = {
+    updateScript = gitUpdater { };
+    tests = {
+      inherit zathura;
+    };
   };
 
   meta = {
