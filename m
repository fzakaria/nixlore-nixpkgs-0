From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] disktree: skip test that fails on ZFS builders
Date: Tue, 08 Dec 2026 19:57:48 +0000
Message-ID: <599553.patch.d8ac921d29dd@nixpkgs.nixlore.dev>
In-Reply-To: <599553@nixpkgs.nixlore.dev>
References: <599553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599553/commits/d8ac921d29ddfbee92215beac496589b9188c689
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/di/disktree/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/di/disktree/package.nix b/pkgs/by-name/di/disktree/package.nix
index 52298c124d2d..7e6ee177aab1 100644
--- a/pkgs/by-name/di/disktree/package.nix
+++ b/pkgs/by-name/di/disktree/package.nix
@@ -63,6 +63,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # `finish_scan` asserts `is_indexing` is still true, which races when the
     # background scan finishes before the test polls it.
     "--skip=tests::enter_in_the_focused_volume_picker_scans_the_selected_root"
+    # Asserts a file's allocated size right after writing it; on ZFS builders
+    # st_blocks lags until the txg commits, so it reads 512. The fsync added
+    # upstream in tobi/disktree#109 doesn't change that.
+    "--skip=scan::tests::disk_usage_is_whole_allocation_units"
   ];
   nativeCheckInputs = [ util-linux ];
 
