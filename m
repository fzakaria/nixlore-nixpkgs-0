From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.flax: disable failing tests
Date: Fri, 18 Sep 2026 07:12:16 +0000
Message-ID: <564465.patch.7f1a58863ff1@nixpkgs.nixlore.dev>
In-Reply-To: <564465@nixpkgs.nixlore.dev>
References: <564465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564465/commits/7f1a58863ff167410507955a458779ba4194ad74
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/flax/default.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/development/python-modules/flax/default.nix b/pkgs/development/python-modules/flax/default.nix
index 4b64893b7674..c23bb35dbe40 100644
--- a/pkgs/development/python-modules/flax/default.nix
+++ b/pkgs/development/python-modules/flax/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
 
   # build-system
   setuptools,
@@ -47,6 +48,22 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-Zh5PE9pq+loJCIW5EPvtWTco/ouIK3TzJ0o3Ydthz00=";
   };
 
+  patches = [
+    # Adapt to the `jax.experimental.hijax` changes in jax 0.11.2, which removed `HiPrimitive` and
+    # renamed `VJPHiPrimitive` to `HiPrim`.
+    # Both commits are merged upstream but not part of any release yet (latest is 0.12.9).
+    (fetchpatch {
+      name = "hijax-migrate-hiprimitive-to-vjphiprimitive.patch";
+      url = "https://github.com/google/flax/commit/d2b105f0c688d94f4334a7d74e573da382f0b71d.patch";
+      hash = "sha256-fQAQ2AWRYB5RAHkcRsgcNGgusvJxVpiGK6PRn+ZPv7M=";
+    })
+    (fetchpatch {
+      name = "hijax-rename-vjphiprimitive-to-hiprim.patch";
+      url = "https://github.com/google/flax/commit/01854da11286b4109c59d7fd9205f3822fe807d6.patch";
+      hash = "sha256-c28ppUZZkX/5qlLg88r0bQDLWMzkLr7MkzUhGkUm9gA=";
+    })
+  ];
+
   build-system = [
     setuptools
     setuptools-scm
