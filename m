From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] disktree: skip test that fails on ZFS builders
Date: Sun, 15 Nov 2026 05:14:30 +0000
Message-ID: <588472.patch.845415020a3d@nixpkgs.nixlore.dev>
In-Reply-To: <588472@nixpkgs.nixlore.dev>
References: <588472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588472/commits/845415020a3d38f032269dfa6d34e82fe645f09e
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra builds on ZFS, where the test reads a file's allocation before it is
committed. upstream: tobi/disktree#109

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/di/disktree/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/di/disktree/package.nix b/pkgs/by-name/di/disktree/package.nix
index 67c0fe61c222..d1689a9147f9 100644
--- a/pkgs/by-name/di/disktree/package.nix
+++ b/pkgs/by-name/di/disktree/package.nix
@@ -51,6 +51,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoBuildFlags = [ "--package=disktree-app" ];
   cargoTestFlags = [ "--package=disktree-core" ];
+  checkFlags = [
+    # Reads the file's allocation before ZFS commits it, so Hydra's ZFS builders see 512 bytes.
+    # upstream: tobi/disktree#109
+    "--skip=scan::tests::disk_usage_is_whole_allocation_units"
+  ];
 
   postInstall = ''
     install -Dm644 assets/disktree.svg \
