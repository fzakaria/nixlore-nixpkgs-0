From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.daft: skip failing tests on darwin
Date: Sat, 08 Aug 2026 11:05:57 +0000
Message-ID: <550456.patch.05236e7a8f80@nixpkgs.nixlore.dev>
In-Reply-To: <550456@nixpkgs.nixlore.dev>
References: <550456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550456/commits/05236e7a8f80e001b1aa5b0b492a0344f235b5b6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/daft/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/daft/default.nix b/pkgs/development/python-modules/daft/default.nix
index 9da57044c91f..f4705db03038 100644
--- a/pkgs/development/python-modules/daft/default.nix
+++ b/pkgs/development/python-modules/daft/default.nix
@@ -349,6 +349,12 @@ buildPythonPackage (finalAttrs: {
     "test_download_with_none" # None vs nan
     "test_from_pandas_roundtrip" # Timestamp[us] vs Timestamp[ns]
     "test_infer_from_type" # issubclass() arg 1 must be a class (numpy_ndarray_int)
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Flaky:
+    # Failed to get cluster ID from GCS server: TimedOut: Timed out while waiting for GCS to become available.
+    "test_extension_ray_runner"
+    "test_extension_ray_runner_aggregate"
   ];
 
   pythonImportsCheck = [ "daft" ];
