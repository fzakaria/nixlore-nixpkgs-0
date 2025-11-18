From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.equinox: ignore DeprecationWarning in tests
Date: Tue, 18 Nov 2025 22:08:53 +0000
Message-ID: <463012.patch.0800ac3939fd@nixpkgs.nixlore.dev>
In-Reply-To: <463012@nixpkgs.nixlore.dev>
References: <463012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463012/commits/0800ac3939fd79a726b5c6bdd1e66e8b0ef0ca53
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/equinox/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/equinox/default.nix b/pkgs/development/python-modules/equinox/default.nix
index d96939cb3a92..0ede965dc4e7 100644
--- a/pkgs/development/python-modules/equinox/default.nix
+++ b/pkgs/development/python-modules/equinox/default.nix
@@ -57,6 +57,11 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  pytestFlags = [
+    # DeprecationWarning: The default axis_types will change in JAX v0.9.0 to jax.sharding.AxisType.Explicit.
+    "-Wignore::DeprecationWarning"
+  ];
+
   disabledTests = [
     # Failed: DID NOT WARN. No warnings of type (<class 'Warning'>,) were emitted.
     "test_jax_transform_warn"
