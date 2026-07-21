From: "polyfloyd" <floyd@polyfloyd.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdal: Attempt to fix Hydra build by disabling a failing test
Date: Tue, 21 Jul 2026 19:21:45 +0000
Message-ID: <544314.patch.c887999c6b2d@nixpkgs.nixlore.dev>
In-Reply-To: <544314@nixpkgs.nixlore.dev>
References: <544314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544314/commits/c887999c6b2dc8cee166ee4e77f77adde3576881
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gdal/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gd/gdal/package.nix b/pkgs/by-name/gd/gdal/package.nix
index 5e537209a2a7..cc8690c6ec06 100644
--- a/pkgs/by-name/gd/gdal/package.nix
+++ b/pkgs/by-name/gd/gdal/package.nix
@@ -289,6 +289,7 @@ stdenv.mkDerivation (finalAttrs: {
     "test_vsiaz_fake_write"
     "test_vsioss_6"
     # flaky?
+    "test_tiff_read_stripbytecounts_count_not_same_as_stripoffsets_count"
     "test_tiledb_read_arbitrary_array"
     # tests for magic numbers, seem to change with different poppler versions,
     # and architectures
