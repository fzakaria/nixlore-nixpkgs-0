From: =?utf-8?q?Simon_=C5=BDlender?= <pub.git@zlender.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lib/customisation: makeScopeWithSplicing' returns spliced package set
Date: Mon, 03 Nov 2025 21:28:03 +0000
Message-ID: <458251.patch.2d4da9db8421@nixpkgs.nixlore.dev>
In-Reply-To: <458251@nixpkgs.nixlore.dev>
References: <458251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458251/commits/2d4da9db84212c655fef3a4a7b992a8e3e22984e
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index e5f7a81bd221..62cd0d0aeb40 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -726,7 +726,7 @@ rec {
         pkgsTargetTarget = otherSplices.selfTargetTarget;
       };
       spliced = extra spliced0 // spliced0 // keep self;
-      self = f spliced0 // {
+      scopeHelpers = {
         newScope = scope: newScope (spliced // scope);
         callPackage = newScope spliced; # == self.newScope {};
         # N.B. the other stages of the package set spliced in are *not*
@@ -739,8 +739,9 @@ rec {
           });
         packages = f;
       };
+      self = f self // scopeHelpers;
     in
-    self;
+    spliced // scopeHelpers;
 
   /**
     Define a `mkDerivation`-like function based on another `mkDerivation`-like function.
