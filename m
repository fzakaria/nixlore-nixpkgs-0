From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] build-rust-crate: lib.foldl -> lib.filter
Date: Sun, 26 Oct 2025 11:13:11 +0000
Message-ID: <455792.patch.f3965bd71b47@nixpkgs.nixlore.dev>
In-Reply-To: <455792@nixpkgs.nixlore.dev>
References: <455792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455792/commits/f3965bd71b476222a9881657a5d4bea4fb230147
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/build-rust-crate/helpers.nix       | 7 +------
 .../rust/build-rust-crate/test/brotli-crates.nix           | 7 +------
 2 files changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/build-support/rust/build-rust-crate/helpers.nix b/pkgs/build-support/rust/build-rust-crate/helpers.nix
index a72bb505a401..d9dc7cc8a57e 100644
--- a/pkgs/build-support/rust/build-rust-crate/helpers.nix
+++ b/pkgs/build-support/rust/build-rust-crate/helpers.nix
@@ -9,12 +9,7 @@
       lib.foldl' (features: fun: fun features) (lib.attrsets.recursiveUpdate f up) functions
     );
   mapFeatures = features: map (fun: fun { features = features; });
-  mkFeatures =
-    feat:
-    lib.foldl (
-      features: featureName:
-      if feat.${featureName} or false then [ featureName ] ++ features else features
-    ) [ ] (lib.attrNames feat);
+  mkFeatures = feat: lib.filter (featureName: feat.${featureName}) (lib.attrNames feat);
   include =
     includedFiles: src:
     builtins.filterSource (
diff --git a/pkgs/build-support/rust/build-rust-crate/test/brotli-crates.nix b/pkgs/build-support/rust/build-rust-crate/test/brotli-crates.nix
index 1155338c2fb1..bdc809b85fa8 100644
--- a/pkgs/build-support/rust/build-rust-crate/test/brotli-crates.nix
+++ b/pkgs/build-support/rust/build-rust-crate/test/brotli-crates.nix
@@ -25,12 +25,7 @@ let
       lib.lists.foldl' (features: fun: fun features) (lib.attrsets.recursiveUpdate f up) functions
     );
   mapFeatures = features: map (fun: fun { features = features; });
-  mkFeatures =
-    feat:
-    lib.lists.foldl (
-      features: featureName:
-      if feat.${featureName} or false then [ featureName ] ++ features else features
-    ) [ ] (builtins.attrNames feat);
+  mkFeatures = feat: lib.filter (featureName: feat.${featureName}) (lib.attrNames feat);
 in
 rec {
   alloc_no_stdlib_1_3_0_ =
