From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zfs_2_4: apply patch for #18366 (dedup=on data corruption)
Date: Fri, 26 Jun 2026 17:05:10 +0000
Message-ID: <535741.patch.4eb94a328f82@nixpkgs.nixlore.dev>
In-Reply-To: <535741@nixpkgs.nixlore.dev>
References: <535741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535741/commits/4eb94a328f82589b434ce99d76cc9639df227d37
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was reproducible with substitution of large NARs with a lot of
files and a dedup=on Nix store. While Nix would correctly produce a
signature verification error if the hash was known, builds could
silently be corrupt.

TrueNAS backported this, so let's as well so this doesn't bite anyone
else.

See: https://github.com/truenas/zfs/pull/390
See: https://github.com/openzfs/zfs/issues/18366
See: https://github.com/openzfs/zfs/pull/18544
Signed-off-by: Morgan Jones <me@numin.it>
(cherry picked from commit 371a8196076f92b9d21111f714fd0a0061d98af7)
---
 pkgs/os-specific/linux/zfs/2_4.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/os-specific/linux/zfs/2_4.nix b/pkgs/os-specific/linux/zfs/2_4.nix
index 42f1229e84c4..3cc7cbf30da4 100644
--- a/pkgs/os-specific/linux/zfs/2_4.nix
+++ b/pkgs/os-specific/linux/zfs/2_4.nix
@@ -18,6 +18,15 @@ callPackage ./generic.nix args {
   # this package should point to the latest release.
   version = "2.4.2";
 
+  extraPatches = [
+    # https://github.com/openzfs/zfs/issues/18366
+    # dedup data corruption fix unreleased as of OpenZFS 2.4.3
+    (fetchpatch {
+      url = "https://github.com/openzfs/zfs/commit/6fb72fda0f60d9efb591e320f83f78b19ec451cc.patch?full_index=1";
+      hash = "sha256-UuSVmO61Ux5S3F+JAtRnHyeVS4EFobDTKBuD5s8PI+k=";
+    })
+  ];
+
   tests = {
     inherit (nixosTests.zfs) series_2_4;
   }
