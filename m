From: "Nikita Shirokov" <braindefender@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] superfile: 1.3.3 -> 1.4.0
Date: Sun, 07 Dec 2025 23:23:05 +0000
Message-ID: <468823.patch.9a6d5476d69c@nixpkgs.nixlore.dev>
In-Reply-To: <468823@nixpkgs.nixlore.dev>
References: <468823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468823/commits/9a6d5476d69c0a5ddf38b8af1125077ea8685c86
X-GitHub-Login: braindefender
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/superfile/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/su/superfile/package.nix b/pkgs/by-name/su/superfile/package.nix
index 24c64a9ac658..800bd57eca30 100644
--- a/pkgs/by-name/su/superfile/package.nix
+++ b/pkgs/by-name/su/superfile/package.nix
@@ -6,9 +6,10 @@
   nix-update-script,
   writableTmpDirAsHomeHook,
   exiftool,
+  zoxide,
 }:
 let
-  version = "1.3.3";
+  version = "1.4.0";
   tag = "v${version}";
 in
 buildGoModule {
@@ -19,19 +20,21 @@ buildGoModule {
     owner = "yorukot";
     repo = "superfile";
     inherit tag;
-    hash = "sha256-A1SWsBcPtGNbSReslp5L3Gg4hy3lDSccqGxFpLfVPrk=";
+    hash = "sha256-famFzCmernwgY70UIhJEbN2ERe4DMuSyf/DbM3e0LQA=";
   };
 
-  vendorHash = "sha256-sqt0BzJW1nu6gYAhscrXlTAbwIoUY7JAOuzsenHpKEI=";
+  vendorHash = "sha256-quobh++hsMbofbjXfquSzMgLtuLP3aLG+fcMnZiZ2Cg=";
 
   ldflags = [
     "-s"
     "-w"
   ];
 
-  nativeBuildInputs = [ exiftool ];
-
-  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+  nativeCheckInputs = [
+    writableTmpDirAsHomeHook
+    exiftool
+    zoxide
+  ];
 
   # Upstream notes that this could be flaky, and it consistently fails for me.
   checkFlags = [
