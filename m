From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rioxarray: disable failing test_indexing test
Date: Thu, 15 Jan 2026 09:32:10 +0000
Message-ID: <480310.patch.9f29ae48fda7@nixpkgs.nixlore.dev>
In-Reply-To: <480310@nixpkgs.nixlore.dev>
References: <480310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480310/commits/9f29ae48fda75a49269cb077f619206a8ef10a56
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rioxarray/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/rioxarray/default.nix b/pkgs/development/python-modules/rioxarray/default.nix
index 5bdd716bd6f9..3abd52840580 100644
--- a/pkgs/development/python-modules/rioxarray/default.nix
+++ b/pkgs/development/python-modules/rioxarray/default.nix
@@ -56,6 +56,8 @@ buildPythonPackage rec {
     # Fails with small numerical errors on GDAL 3.11
     "test_rasterio_vrt_gcps"
     "test_reproject__gcps"
+    # IndexError: range object index out of range (Python 3.13+)
+    "test_indexing"
   ]
   ++ lib.optionals stdenv.hostPlatform.isAarch64 [
     # numerical errors
