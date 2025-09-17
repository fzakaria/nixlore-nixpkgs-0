From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/20] buildRustPackage: windows -> windowsPackages
Date: Wed, 17 Sep 2025 21:40:19 +0000
Message-ID: <443874.patch.3cafcdf44c98@nixpkgs.nixlore.dev>
In-Reply-To: <443874@nixpkgs.nixlore.dev>
References: <443874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443874/commits/3cafcdf44c980f15838154a437ceb6319f46a7ac
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/build-rust-package/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index 7efbc8a9ea36..194f03860a96 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -12,7 +12,7 @@
   cargo-auditable,
   buildPackages,
   rustc,
-  windows,
+  windowsPackages,
 }:
 
 lib.extendMkDerivation {
@@ -139,7 +139,7 @@ lib.extendMkDerivation {
           cargo
         ];
 
-      buildInputs = buildInputs ++ lib.optionals stdenv.hostPlatform.isMinGW [ windows.pthreads ];
+      buildInputs = buildInputs ++ lib.optionals stdenv.hostPlatform.isMinGW [ windowsPackages.pthreads ];
 
       patches = cargoPatches ++ patches;
 
