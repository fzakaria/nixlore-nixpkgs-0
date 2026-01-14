From: "gusjengis" <anthony.j.green@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] hyprlog: responding to feedback, generating cargoHash
Date: Wed, 14 Jan 2026 05:24:03 +0000
Message-ID: <479935.patch.da0b260bfa5b@nixpkgs.nixlore.dev>
In-Reply-To: <479935@nixpkgs.nixlore.dev>
References: <479935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479935/commits/da0b260bfa5bb3c6eb56c533a5e4d8b375c04876
X-GitHub-Login: gusjengis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprlog/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/hy/hyprlog/package.nix b/pkgs/by-name/hy/hyprlog/package.nix
index 564b7eac4bc5..57baf30a0c94 100644
--- a/pkgs/by-name/hy/hyprlog/package.nix
+++ b/pkgs/by-name/hy/hyprlog/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  finalAttrs,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -11,15 +12,13 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "gusjengis";
     repo = "hyprlog";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-nHTUa7UpdlsO4TUrQfGo82KlgXkG3RxC9iyfiDOmOyQ=";
   };
 
-  cargoLock = {
-    lockFile = "${src}/Cargo.lock";
-  };
+  cargoHash = "sha256-nHTUa7UpdlsO4TUrQfGo82KlgXkG3RxC9iyfiDOmOyQ=";
 
-  meta = with lib; {
+  meta = {
     description = "Hyprland focus/activity logger";
     homepage = "https://github.com/gusjengis/hyprlog";
     license = licenses.mit;
