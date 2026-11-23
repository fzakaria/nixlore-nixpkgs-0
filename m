From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] canokey-qemu: add pkgConfigModules/hasPkgConfigModules
Date: Mon, 23 Nov 2026 21:26:17 +0000
Message-ID: <592270.patch.71b5bee3f171@nixpkgs.nixlore.dev>
In-Reply-To: <592270@nixpkgs.nixlore.dev>
References: <592270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592270/commits/71b5bee3f171402bbdece87346e5aead7d92625f
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/canokey-qemu/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/canokey-qemu/package.nix b/pkgs/by-name/ca/canokey-qemu/package.nix
index b13fecc4ac8b..039567861ab7 100644
--- a/pkgs/by-name/ca/canokey-qemu/package.nix
+++ b/pkgs/by-name/ca/canokey-qemu/package.nix
@@ -5,6 +5,7 @@
   cmake,
   python3Packages,
   unstableGitUpdater,
+  testers,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "canokey-qemu";
@@ -73,7 +74,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
+  passthru = {
+    updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
+    tests.pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+      version = "1";
+    };
+  };
 
   __structuredAttrs = true;
 
@@ -83,5 +90,6 @@ stdenv.mkDerivation (finalAttrs: {
     longDescription = "A virtual OPENPGP and FIDO2 card. Only for testing purpose. There is no warranty on security.";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ symphorien ];
+    pkgConfigModules = [ "canokey-qemu" ];
   };
 })
