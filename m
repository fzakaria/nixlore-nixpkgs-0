From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] vsce: use finalAttrs.finalPackage in testers.testVersion
Date: Tue, 05 Aug 2025 07:22:40 +0000
Message-ID: <431103.patch.28ceb089dc75@nixpkgs.nixlore.dev>
In-Reply-To: <431103@nixpkgs.nixlore.dev>
References: <431103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431103/commits/28ceb089dc75ea40fdea50916a8e1ec83b6577a2
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vs/vsce/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/vs/vsce/package.nix b/pkgs/by-name/vs/vsce/package.nix
index 764e7a0fa712..2ba7ff9a0144 100644
--- a/pkgs/by-name/vs/vsce/package.nix
+++ b/pkgs/by-name/vs/vsce/package.nix
@@ -6,7 +6,6 @@
   libsecret,
   python3,
   testers,
-  vsce,
   nix-update-script,
 }:
 
@@ -39,7 +38,7 @@ buildNpmPackage (finalAttrs: {
 
   passthru = {
     tests.version = testers.testVersion {
-      package = vsce;
+      package = finalAttrs.finalPackage;
     };
     updateScript = nix-update-script {
       extraArgs = [
