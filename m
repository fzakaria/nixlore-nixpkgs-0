From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libburn: adopt, modernize, cleanup
Date: Tue, 17 Nov 2026 15:28:11 +0000
Message-ID: <589558.patch.c01201e9c4e0@nixpkgs.nixlore.dev>
In-Reply-To: <589558@nixpkgs.nixlore.dev>
References: <589558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589558/commits/c01201e9c4e0df39388401dcadaac5d2e6813781
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libburn/package.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libburn/package.nix b/pkgs/by-name/li/libburn/package.nix
index 4c16729940a9..faffd7f37a34 100644
--- a/pkgs/by-name/li/libburn/package.nix
+++ b/pkgs/by-name/li/libburn/package.nix
@@ -4,6 +4,8 @@
   fetchFromGitea,
   autoreconfHook,
   pkg-config,
+  versionCheckHook,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -14,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
     domain = "dev.lovelyhq.com";
     owner = "libburnia";
     repo = "libburn";
-    rev = "release-${finalAttrs.version}";
+    tag = "release-${finalAttrs.version}";
     hash = "sha256-W/9dUUQGB1V76G9YshNjJcrptAuVVcsXiM5ZQ9Q50Xs=";
   };
 
@@ -25,17 +27,25 @@ stdenv.mkDerivation (finalAttrs: {
 
   outputs = [
     "out"
+    "dev"
     "man"
   ];
 
   strictDeps = true;
+  __structuredAttrs = true;
+  enableParallelBuilding = true;
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     homepage = "https://dev.lovelyhq.com/libburnia/web/wiki";
     description = "Library by which preformatted data get onto optical media: CD, DVD, BD (Blu-Ray)";
-    changelog = "https://dev.lovelyhq.com/libburnia/libburn/src/tag/${finalAttrs.src.rev}/ChangeLog";
+    changelog = "https://dev.lovelyhq.com/libburnia/libburn/src/tag/${finalAttrs.src.tag}/ChangeLog";
     license = lib.licenses.gpl2Plus;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ ccicnce113424 ];
     mainProgram = "cdrskin";
     platforms = lib.platforms.unix;
   };
