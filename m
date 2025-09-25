From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] git-recent: use `gitMinimal` and `util-linuxMinimal`
Date: Thu, 25 Sep 2025 19:41:21 +0000
Message-ID: <446131.patch.46f1a2ab7506@nixpkgs.nixlore.dev>
In-Reply-To: <446131@nixpkgs.nixlore.dev>
References: <446131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446131/commits/46f1a2ab7506d9348f71457101ceda23ce5d1586
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git-recent/default.nix         | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/version-management/git-recent/default.nix b/pkgs/applications/version-management/git-recent/default.nix
index 48f6a97b1043..7266798f9bcb 100644
--- a/pkgs/applications/version-management/git-recent/default.nix
+++ b/pkgs/applications/version-management/git-recent/default.nix
@@ -1,12 +1,11 @@
 {
   lib,
   stdenv,
-  git,
-  less,
   fetchFromGitHub,
   makeBinaryWrapper,
-  # util-linuxMinimal is included because we need the column command
-  util-linux,
+  gitMinimal,
+  less,
+  util-linuxMinimal,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -30,9 +29,9 @@ stdenv.mkDerivation (finalAttrs: {
     wrapProgram $out/bin/git-recent \
       --prefix PATH : "${
         lib.makeBinPath [
-          git
+          gitMinimal
           less
-          util-linux
+          util-linuxMinimal
         ]
       }"
   '';
