From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] m-cli: 2.0.5 -> 2.0.7
Date: Sat, 14 Feb 2026 00:43:55 +0000
Message-ID: <490268.patch.3af2ca24fd4d@nixpkgs.nixlore.dev>
In-Reply-To: <490268@nixpkgs.nixlore.dev>
References: <490268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490268/commits/3af2ca24fd4d9a9bb51d932652454e4a9e600e26
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 60a9edcaf0b7fe4236fe5febc1dff00ce90addda)
---
 pkgs/by-name/m-/m-cli/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/m-/m-cli/package.nix b/pkgs/by-name/m-/m-cli/package.nix
index 92f1e4802347..a50fc8c9938f 100644
--- a/pkgs/by-name/m-/m-cli/package.nix
+++ b/pkgs/by-name/m-/m-cli/package.nix
@@ -2,17 +2,18 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
   pname = "m-cli";
-  version = "2.0.5";
+  version = "2.0.7";
 
   src = fetchFromGitHub {
     owner = "rgcr";
     repo = "m-cli";
-    rev = "v${version}";
-    sha256 = "sha256-41o7RoRlHwAmzSREDhQpq2Lchkz8QPxJRqN42ShUJb8=";
+    tag = "v${version}";
+    sha256 = "sha256-a/X7HaShb8mXJIYtTDxEPN4DcskUDourRFgHnOXksYM=";
   };
 
   dontBuild = true;
@@ -37,6 +38,8 @@ stdenv.mkDerivation rec {
     install -Dt "$out/share/zsh/site-functions/" -m444 completions/zsh/_m
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Swiss Army Knife for macOS";
     inherit (src.meta) homepage;
@@ -44,7 +47,7 @@ stdenv.mkDerivation rec {
     license = lib.licenses.mit;
 
     platforms = lib.platforms.darwin;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ anish ];
     mainProgram = "m";
   };
 }
