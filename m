From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] microbin: use system sqlite and zstd
Date: Sun, 08 Nov 2026 11:14:54 +0000
Message-ID: <584906.patch.4a2eba55d2d4@nixpkgs.nixlore.dev>
In-Reply-To: <584906@nixpkgs.nixlore.dev>
References: <584906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584906/commits/4a2eba55d2d406e80b07258e0a24f85a383d0b3d
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/mi/microbin/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/mi/microbin/package.nix b/pkgs/by-name/mi/microbin/package.nix
index c43fdfca8a19..b1f8934f90c7 100644
--- a/pkgs/by-name/mi/microbin/package.nix
+++ b/pkgs/by-name/mi/microbin/package.nix
@@ -6,6 +6,8 @@
   pkg-config,
   rustPlatform,
   nix-update-script,
+  sqlite,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -26,6 +28,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     oniguruma
     openssl
+    sqlite
+    zstd
   ];
 
   env = {
