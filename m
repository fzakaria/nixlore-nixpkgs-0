From: "JuliusFreudenberger" <julius+git@jfreudenberger.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pocketbase: Switch to new source url
Date: Wed, 28 Oct 2026 17:56:18 +0000
Message-ID: <580163.patch.43c9d18760a8@nixpkgs.nixlore.dev>
In-Reply-To: <580163@nixpkgs.nixlore.dev>
References: <580163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580163/commits/43c9d18760a8caede6ccbac81e1f67af3d351374
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pocketbase is hosted on custom code forge BugStage, so use generic
fetchgit for fetching code.
---
 pkgs/by-name/po/pocketbase/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/po/pocketbase/package.nix b/pkgs/by-name/po/pocketbase/package.nix
index 7a1c35cc9289..209b3d49fe61 100644
--- a/pkgs/by-name/po/pocketbase/package.nix
+++ b/pkgs/by-name/po/pocketbase/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildGoModule,
-  fetchFromGitHub,
+  fetchgit,
   nix-update-script,
 }:
 
@@ -9,9 +9,8 @@ buildGoModule (finalAttrs: {
   pname = "pocketbase";
   version = "0.39.11";
 
-  src = fetchFromGitHub {
-    owner = "pocketbase";
-    repo = "pocketbase";
+  src = fetchgit {
+    url = "https://ganigeorgiev.com/git/pocketbase/pocketbase";
     rev = "v${finalAttrs.version}";
     hash = "sha256-HpnjEP7FCIIBTazrW8Lx6S/ez0W7NbYfvogbLCRmnZQ=";
   };
@@ -38,7 +37,7 @@ buildGoModule (finalAttrs: {
 
   meta = {
     description = "Open Source realtime backend in 1 file";
-    homepage = "https://github.com/pocketbase/pocketbase";
+    homepage = "https://ganigeorgiev.com/pocketbase/pocketbase";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       thilobillerbeck
