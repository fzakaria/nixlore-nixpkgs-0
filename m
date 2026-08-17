From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.equinox: make pytest ignore UserWarning
Date: Mon, 17 Aug 2026 21:13:56 +0000
Message-ID: <553714.patch.edbdbfbd5c66@nixpkgs.nixlore.dev>
In-Reply-To: <553714@nixpkgs.nixlore.dev>
References: <553714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553714/commits/edbdbfbd5c6604a02e90b0b09d1a16fc9f456e92
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/equinox/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/equinox/default.nix b/pkgs/development/python-modules/equinox/default.nix
index 62f10ee108c2..c91178541946 100644
--- a/pkgs/development/python-modules/equinox/default.nix
+++ b/pkgs/development/python-modules/equinox/default.nix
@@ -59,6 +59,13 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "equinox" ];
 
+  pytestFlags = [
+    # UserWarning: Explicitly requested dtype int64 requested in ShapeDtypeStruct is not available, and will be truncated to dtype int32.
+    # To enable more dtypes, set the jax_enable_x64 configuration option or the JAX_ENABLE_X64 shell environment variable.
+    # See https://github.com/jax-ml/jax#current-gotchas for more.
+    "-Wignore::UserWarning"
+  ];
+
   disabledTests = [
     # Flaky under heavy load:
     #   AssertionError: Non-linear scaling detected: ratio=1.56
