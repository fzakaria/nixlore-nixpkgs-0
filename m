From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3packages.emmiai-noether: fix build
Date: Tue, 28 Jul 2026 11:56:02 +0000
Message-ID: <546644.patch.31b5b6cabe09@nixpkgs.nixlore.dev>
In-Reply-To: <546644@nixpkgs.nixlore.dev>
References: <546644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546644/commits/31b5b6cabe09ca131c7f643e5c84f85c2836149d
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/emmiai-noether/default.nix        | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/python-modules/emmiai-noether/default.nix b/pkgs/development/python-modules/emmiai-noether/default.nix
index d2e626088d01..8990619423a4 100644
--- a/pkgs/development/python-modules/emmiai-noether/default.nix
+++ b/pkgs/development/python-modules/emmiai-noether/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
 
   # build-system
   setuptools,
@@ -44,6 +45,17 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-ySQxI0n4mPKio7tlRkRRdSq/ieIigznur2CZhJfbyLs=";
   };
 
+  patches = [
+    # Use the correct version in pyproject.toml
+    # Can be removed in the next release
+    # See https://github.com/Emmi-AI/noether/pull/205
+    (fetchpatch {
+      name = "fix-pyproject-version.patch";
+      url = "https://github.com/Emmi-AI/noether/commit/bb86d54755e01de8131b0742c3ce9d5f417d6b84.patch";
+      hash = "sha256-M96WQdyEe629IxLHOKVHYiBMFWx1dZ+ZU7w5I8IxAwg=";
+    })
+  ];
+
   build-system = [
     setuptools
     setuptools-scm
