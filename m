From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.s3torchconnectorclient: fix build
Date: Tue, 17 Nov 2026 11:40:12 +0000
Message-ID: <589476.patch.da49ec9fb50c@nixpkgs.nixlore.dev>
In-Reply-To: <589476@nixpkgs.nixlore.dev>
References: <589476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589476/commits/da49ec9fb50ca6436d2a521134fab28f111763b3
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/s3torchconnectorclient/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/s3torchconnectorclient/default.nix b/pkgs/development/python-modules/s3torchconnectorclient/default.nix
index 82141fed0d99..f9f11d95b590 100644
--- a/pkgs/development/python-modules/s3torchconnectorclient/default.nix
+++ b/pkgs/development/python-modules/s3torchconnectorclient/default.nix
@@ -6,9 +6,12 @@
   pytestCheckHook,
   cmake,
   hypothesis,
+  libgit2,
+  pkg-config,
   rustPackages,
   setuptools-rust,
   torch,
+  zlib,
 }:
 
 let
@@ -37,12 +40,18 @@ buildPythonPackage rec {
   nativeBuildInputs = [
     cargo
     cmake
+    pkg-config
     rustc
     rustPlatform.cargoSetupHook
     rustPlatform.bindgenHook
     setuptools-rust
   ];
 
+  buildInputs = [
+    libgit2
+    zlib
+  ];
+
   # Patch metrics-0.24.1 to fix E0521 borrow-checker error under newer rustc.
   # Backport of the fix from metrics 0.24.2. See: https://github.com/rust-lang/rust/issues/141402
   postPatch = ''
@@ -53,7 +62,7 @@ buildPythonPackage rec {
   dontUseCmakeConfigure = true;
 
   env = {
-    CFLAGS = "-Wno-stringop-overflow -Wno-array-bounds -Wno-restrict";
+    CFLAGS = "-Wno-stringop-overflow -Wno-array-bounds -Wno-restrict -Wno-discarded-qualifiers";
     # pyo3-0.24.1 declares support only up to Python 3.13; use stable ABI for forward compat
     PYO3_USE_ABI3_FORWARD_COMPATIBILITY = "1";
   };
