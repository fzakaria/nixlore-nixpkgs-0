From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xrizer: 0.3 -> 0.4
Date: Mon, 19 Jan 2026 18:44:52 +0000
Message-ID: <481729.patch.46d21ee38508@nixpkgs.nixlore.dev>
In-Reply-To: <481729@nixpkgs.nixlore.dev>
References: <481729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481729/commits/46d21ee385080cec949ce0fbfe5de656279663f9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Supreeeme/xrizer/releases/tag/v0.4

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit ce872cc2def718b01e51aafe30e78e51a6922589)
---
 pkgs/by-name/xr/xrizer/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/xr/xrizer/package.nix b/pkgs/by-name/xr/xrizer/package.nix
index fc77532e1949..fd8cdf9a12fb 100644
--- a/pkgs/by-name/xr/xrizer/package.nix
+++ b/pkgs/by-name/xr/xrizer/package.nix
@@ -14,24 +14,25 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "xrizer";
-  version = "0.3";
+  version = "0.4";
 
   src = fetchFromGitHub {
     owner = "Supreeeme";
     repo = "xrizer";
     tag = "v${version}";
-    hash = "sha256-o6/uGbczYp5t6trjFIltZAMSM61adn+BvNb1fBhBSsk=";
+    hash = "sha256-IRhLWlGHywp0kZe5aGmMHAF1zZwva3sGg68eG1E2K9A=";
   };
 
   patches = [
+    # https://github.com/Supreeeme/xrizer/pull/262
     (fetchpatch2 {
-      name = "xrizer-fix-flaky-tests.patch";
-      url = "https://github.com/Supreeeme/xrizer/commit/f58d797e75a8d920982abeaeedee83877dd3c493.diff?full_index=1";
-      hash = "sha256-TI++ZY7QX1iaj3WT0woXApSY2Tairraao5kzF77ewYY=";
+      name = "xrizer-fix-aarch64.patch";
+      url = "https://github.com/Supreeeme/xrizer/commit/70ea6f616cd7608462cdf2f5bf76a85acf23fe33.patch?full_index=1";
+      hash = "sha256-Bwu/GjsaoS1VqpXmijBuZcJFUf6kRYWYWpGxm40AWyc=";
     })
   ];
 
-  cargoHash = "sha256-kXcnD98ZaqRAA3jQvIoWSRC37Uq8l5PUYEzubxfMuUI=";
+  cargoHash = "sha256-orfK5pwWv91hA7Ra3Kk+isFTR+qMHSZ0EYZTVbf0fO0=";
 
   nativeBuildInputs = [
     pkg-config
