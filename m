From: "Mr. why" <silicalet@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] atomgit-cli: 0.6.0 -> 0.7.1
Date: Sun, 23 Aug 2026 15:24:13 +0000
Message-ID: <555775.patch.08d95300dd5f@nixpkgs.nixlore.dev>
In-Reply-To: <555775@nixpkgs.nixlore.dev>
References: <555775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555775/commits/08d95300dd5f969bc0fe91105721c71d4a977fea
X-GitHub-Login: silicalet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update atomgit-cli to the latest upstream release.

The 0.7.1 tests invoke git during the build, so include gitMinimal in the test environment.

Changelog: https://atomgit.com/hust-open-atom-club/atomgit-cli/tags/v0.7.1
(cherry picked from commit b804f6c0f9efc153a3579c04fc4f68f5ca2c9a6f)
---
 pkgs/by-name/at/atomgit-cli/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/at/atomgit-cli/package.nix b/pkgs/by-name/at/atomgit-cli/package.nix
index c000c43195bf..52d3fa9c9c9d 100644
--- a/pkgs/by-name/at/atomgit-cli/package.nix
+++ b/pkgs/by-name/at/atomgit-cli/package.nix
@@ -4,6 +4,7 @@
   buildGoModule,
   fetchgit,
   gitMinimal,
+  gitUpdater,
   makeWrapper,
   versionCheckHook,
   writableTmpDirAsHomeHook,
@@ -14,15 +15,15 @@ buildGoModule (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "atomgit-cli";
-  version = "0.6.0";
+  version = "0.7.1";
 
   src = fetchgit {
     url = "https://atomgit.com/hust-open-atom-club/atomgit-cli.git";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-LBkozdOmNs3SbyUrwgim0pw4v3Irg44hH2lAsRdRpWk=";
+    hash = "sha256-SyOGkxDgkfQUeaHp6F+FhTLqWYCWvG7RVqVw1wfE1Uw=";
   };
 
-  vendorHash = "sha256-7K17JaXFsjf163g5PXCb5ng2gYdotnZ2IDKk8KFjNj0=";
+  vendorHash = "sha256-gkVSHoo7BWMy/vSKq2+sgm/TAhC4WYl04OXfG6INrG4=";
 
   subPackages = [ "cmd/ag" ];
 
@@ -41,6 +42,8 @@ buildGoModule (finalAttrs: {
 
   nativeBuildInputs = [ makeWrapper ];
 
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
   postFixup = ''
     wrapProgram $out/bin/ag \
       --prefix PATH : ${
@@ -49,6 +52,7 @@ buildGoModule (finalAttrs: {
   '';
 
   nativeInstallCheckInputs = [
+    gitMinimal
     versionCheckHook
     writableTmpDirAsHomeHook
   ];
