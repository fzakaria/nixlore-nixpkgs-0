From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cfn-changeset-viewer: switch to nix-update-script
Date: Sun, 26 Oct 2025 22:37:57 +0000
Message-ID: <456022.patch.d0066b97841d@nixpkgs.nixlore.dev>
In-Reply-To: <456022@nixpkgs.nixlore.dev>
References: <456022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456022/commits/d0066b97841d06dfb24d7d22464580e5c4ef80ed
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cf/cfn-changeset-viewer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cf/cfn-changeset-viewer/package.nix b/pkgs/by-name/cf/cfn-changeset-viewer/package.nix
index ca55f2accb1f..8a4af1eb04b1 100644
--- a/pkgs/by-name/cf/cfn-changeset-viewer/package.nix
+++ b/pkgs/by-name/cf/cfn-changeset-viewer/package.nix
@@ -1,8 +1,8 @@
 {
   buildNpmPackage,
   fetchFromGitHub,
-  gitUpdater,
   lib,
+  nix-update-script,
   versionCheckHook,
 }:
 
@@ -27,7 +27,7 @@ buildNpmPackage rec {
   versionCheckProgramArg = "--version";
   doInstallCheck = true;
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "CLI to view the changes calculated in a CloudFormation ChangeSet in a more human-friendly way";
