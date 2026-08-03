From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.botorch: fix build
Date: Mon, 03 Aug 2026 17:42:15 +0000
Message-ID: <548882.patch.9c3f30e89445@nixpkgs.nixlore.dev>
In-Reply-To: <548882@nixpkgs.nixlore.dev>
References: <548882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548882/commits/9c3f30e894454068cdb4c1623bf0deecec272a79
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/botorch/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/botorch/default.nix b/pkgs/development/python-modules/botorch/default.nix
index 1cc078b4224a..0bcaf74767cd 100644
--- a/pkgs/development/python-modules/botorch/default.nix
+++ b/pkgs/development/python-modules/botorch/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
 
   # build-system
   setuptools,
@@ -42,6 +43,16 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-tUTtImqPlbS8g1oLoTTCCWQbeLwLop13qPjFrQeMtb8=";
   };
 
+  patches = [
+    # Allow scipy 1.18 in batched L-BFGS-B fast path
+    # https://github.com/meta-pytorch/botorch/pull/3328
+    (fetchpatch {
+      name = "scipy-1.18.patch";
+      url = "https://github.com/meta-pytorch/botorch/commit/611f14acc8c1b2f30ce2ae058568d90f96bbb2ec.patch";
+      hash = "sha256-PiXq9GmPaWQXh+emY7aNI53Y+ufl8K5uOFa8GD0clP8=";
+    })
+  ];
+
   build-system = [
     setuptools
     setuptools-scm
