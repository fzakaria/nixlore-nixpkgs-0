From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] rustPlatform.fetchCargoVendor: pass pname, version and hash to vendorStaging
Date: Fri, 03 Jul 2026 23:20:40 +0000
Message-ID: <538272.patch.64b3573c7d81@nixpkgs.nixlore.dev>
In-Reply-To: <538272@nixpkgs.nixlore.dev>
References: <538272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538272/commits/64b3573c7d81da1f2f8565b2071cfab1815dad8d
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/fetch-cargo-vendor.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/build-support/rust/fetch-cargo-vendor.nix b/pkgs/build-support/rust/fetch-cargo-vendor.nix
index b061a35ec7d7..25d0b4a17023 100644
--- a/pkgs/build-support/rust/fetch-cargo-vendor.nix
+++ b/pkgs/build-support/rust/fetch-cargo-vendor.nix
@@ -31,10 +31,7 @@ let
 
   removedArgs = [
     "name"
-    "pname"
-    "version"
     "nativeBuildInputs"
-    "hash"
   ];
 
   fetchCargoVendorUtil = writers.writePython3Bin "fetch-cargo-vendor-util" {
