From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] servo: 0.0.1-unstable-2025-10-29 -> 0.0.1-unstable-2025-11-12
Date: Thu, 02 Oct 2025 04:26:45 +0000
Message-ID: <447898.patch.24a336b75c1b@nixpkgs.nixlore.dev>
In-Reply-To: <447898@nixpkgs.nixlore.dev>
References: <447898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447898/commits/24a336b75c1b1cf109996804ed3b278e9114b78e
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mozjs-sys build script was updated and doesn't require our workaround
to find the capi any longer.
---
 pkgs/by-name/se/servo/package.nix | 19 ++++---------------
 1 file changed, 4 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/se/servo/package.nix b/pkgs/by-name/se/servo/package.nix
index e2f25f468787..fa44247c99fa 100644
--- a/pkgs/by-name/se/servo/package.nix
+++ b/pkgs/by-name/se/servo/package.nix
@@ -65,13 +65,13 @@ in
 
 rustPlatform.buildRustPackage {
   pname = "servo";
-  version = "0.0.1-unstable-2025-10-29";
+  version = "0.0.1-unstable-2025-11-12";
 
   src = fetchFromGitHub {
     owner = "servo";
     repo = "servo";
-    rev = "32c0c41d118e55fda1ab9aa778c2a59fa27710e9";
-    hash = "sha256-kQbwqKTsW5gkEeHE7Yp/fbGObjUJnvOG/0U6RSZc7oU=";
+    rev = "59526928afc81c840f9890eb0a653b16e8128ba6";
+    hash = "sha256-BidSQ/c4dST5qJLHZX5Sbcnw7JxfQl/mlI2F6qg0fxw=";
     # Breaks reproducibility depending on whether the picked commit
     # has other ref-names or not, which may change over time, i.e. with
     # "ref-names: HEAD -> main" as long this commit is the branch HEAD
@@ -81,7 +81,7 @@ rustPlatform.buildRustPackage {
     '';
   };
 
-  cargoHash = "sha256-wwS4fhYG8pvmNLCgSO26yf65No7wL1Xrqm+38sP2pxM=";
+  cargoHash = "sha256-qVpQ/LK8aAy2MrcuY4Hr3cv6+xh/vtxQZfN8Et3yPik=";
 
   # set `HOME` to a temp dir for write access
   # Fix invalid option errors during linking (https://github.com/mozilla/nixpkgs-mozilla/commit/c72ff151a3e25f14182569679ed4cd22ef352328)
@@ -112,17 +112,6 @@ rustPlatform.buildRustPackage {
 
   env.UV_PYTHON = customPython.interpreter;
 
-  postPatch = ''
-    # mozjs-sys attempts to find the header path of the icu_capi crate through cargo-metadata at build time.
-    # Unfortunately, cargo-metadata also attempts to fetch optional, disabled crates in the process.
-    # As these are not part of servo's Cargo.lock, they are not included in our cache and cargo-metadata fails.
-    # We work around this by finding the header path ourselves and substituting the invocation in mozjs-sys' build.rs.
-    icu_capi_dir=$(find $cargoDepsCopy -maxdepth 2 -type d -name icu_capi-\*)
-    icu_c_include_path="$icu_capi_dir/bindings/c"
-    substituteInPlace $cargoDepsCopy/mozjs_sys-*/build.rs \
-      --replace-fail "let icu_c_include_path = get_icu_capi_include_path();" "let icu_c_include_path = \"$icu_c_include_path\".to_string();"
-  '';
-
   buildInputs = [
     fontconfig
     freetype
