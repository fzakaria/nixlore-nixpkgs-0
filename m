From: "Johannes Arnold" <jarnold@b1-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-tuwunel: 2.0.0-assets -> 2.1.0
Date: Thu, 03 Dec 2026 17:23:59 +0000
Message-ID: <597122.patch.ab5ebc9f3a5f@nixpkgs.nixlore.dev>
In-Reply-To: <597122@nixpkgs.nixlore.dev>
References: <597122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597122/commits/ab5ebc9f3a5fcf6318d316f65f3d5f1a1eebb6c1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7f852a2f618e7cb858c0e5b6c8c1ebca9cbbb2ae)
---
 pkgs/by-name/ma/matrix-tuwunel/package.nix           | 9 ++++++---
 pkgs/by-name/ma/matrix-tuwunel/recursion-limit.patch | 8 ++++++++
 2 files changed, 14 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/ma/matrix-tuwunel/recursion-limit.patch

diff --git a/pkgs/by-name/ma/matrix-tuwunel/package.nix b/pkgs/by-name/ma/matrix-tuwunel/package.nix
index 1516f3216493..48324a9347ce 100644
--- a/pkgs/by-name/ma/matrix-tuwunel/package.nix
+++ b/pkgs/by-name/ma/matrix-tuwunel/package.nix
@@ -91,13 +91,13 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "matrix-tuwunel";
-  version = "2.0.0-assets";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "matrix-construct";
     repo = "tuwunel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-klBp0a9ad+TTNr5t3CDhCpM/t5Ndqw3FIxVvm6kMmvA=";
+    hash = "sha256-2qhzCXy6b6vc4Tz9GFszX1rxObZ3j7KsSKjY1TNLOvU=";
   };
 
   # Integration tests require networking. Only run the unit tests.
@@ -106,7 +106,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--bins"
   ];
 
-  cargoHash = "sha256-f7864AwkfSnYLYuFjHLXGKmf+vZoSp4cm+ROIzXBeBw=";
+  cargoHash = "sha256-IaODAYhUSXbp6zMxc2oDtCXvkF6t4Uo20DR/kFuHjQM=";
 
   nativeBuildInputs = [
     pkg-config
@@ -117,6 +117,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # reduce closure size by not storing a reference to rustc-unwrapped
     # alternative to https://github.com/NixOS/nixpkgs/pull/462394
     ./dont-record-compilation-flags.patch
+    # currently required for compilation with the NixOS rust toolchain
+    ./recursion-limit.patch
   ];
 
   buildInputs = [
@@ -152,6 +154,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "gcs_storage"
     "gzip_compression"
     "jwt_login"
+    "livekit"
     "lz4_compression"
     "markdown"
     "mas"
diff --git a/pkgs/by-name/ma/matrix-tuwunel/recursion-limit.patch b/pkgs/by-name/ma/matrix-tuwunel/recursion-limit.patch
new file mode 100644
index 000000000000..71378c7e7161
--- /dev/null
+++ b/pkgs/by-name/ma/matrix-tuwunel/recursion-limit.patch
@@ -0,0 +1,8 @@
+diff --git a/src/service/mod.rs b/src/service/mod.rs
+--- a/src/service/mod.rs
++++ b/src/service/mod.rs
+@@ -1,3 +1,4 @@
++#![recursion_limit = "256"]
+ #![expect(refining_impl_trait)]
+ 
+ mod manager;
