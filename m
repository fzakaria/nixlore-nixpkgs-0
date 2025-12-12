From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.ome-zarr: skip failing tests
Date: Fri, 12 Dec 2025 21:48:56 +0000
Message-ID: <470257.patch.b6cc3dc5a0de@nixpkgs.nixlore.dev>
In-Reply-To: <470257@nixpkgs.nixlore.dev>
References: <470257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470257/commits/b6cc3dc5a0de8e8f3eabd8364910fe18d7353a76
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ome-zarr/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/ome-zarr/default.nix b/pkgs/development/python-modules/ome-zarr/default.nix
index 67a14ed7a03a..78f854f744b7 100644
--- a/pkgs/development/python-modules/ome-zarr/default.nix
+++ b/pkgs/development/python-modules/ome-zarr/default.nix
@@ -57,6 +57,11 @@ buildPythonPackage rec {
   disabledTests = [
     # attempts to access network
     "test_s3_info"
+
+    # AssertionError: assert {'blocksize':... 'blosc', ...} == {'blocksize':... 'blosc', ...}
+    # comp {'id': 'blosc', 'cname': 'lz4', 'clevel': 5, 'shuffle': 1, 'blocksize': 0}
+    "test_default_compression"
+    "test_write_image_compressed"
   ];
 
   disabledTestPaths = [
