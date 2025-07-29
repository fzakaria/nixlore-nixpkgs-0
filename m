From: "Nadir Ishiguro" <23151917+nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] kopia: replace gitUpdater with nix-update script
Date: Tue, 29 Jul 2025 11:28:25 +0000
Message-ID: <429323.patch.2442167ed1e1@nixpkgs.nixlore.dev>
In-Reply-To: <429323@nixpkgs.nixlore.dev>
References: <429323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429323/commits/2442167ed1e1bf1901bede42c6cee2bd767b849d
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gitUpdater does not update vendorHash and thus seems to prevent
auto-updates via r-ryantm.
---
 pkgs/by-name/ko/kopia/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ko/kopia/package.nix b/pkgs/by-name/ko/kopia/package.nix
index 871ebd9a1dc4..23ece9ef3d16 100644
--- a/pkgs/by-name/ko/kopia/package.nix
+++ b/pkgs/by-name/ko/kopia/package.nix
@@ -2,7 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   installShellFiles,
   stdenv,
   testers,
@@ -38,7 +38,7 @@ buildGoModule rec {
   '';
 
   passthru = {
-    updateScript = gitUpdater { rev-prefix = "v"; };
+    updateScript = nix-update-script { };
     tests = {
       kopia-version = testers.testVersion {
         package = kopia;
