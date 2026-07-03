From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] rustPlatform.fetchCargoVendor: simplify hash handling
Date: Fri, 03 Jul 2026 23:20:39 +0000
Message-ID: <538272.patch.e9afb1759c33@nixpkgs.nixlore.dev>
In-Reply-To: <538272@nixpkgs.nixlore.dev>
References: <538272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538272/commits/e9afb1759c33f72ed6a78a62ef469ec7b442ff4a
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drop hashAlgo and make hash algorithm choice future-proof
---
 pkgs/build-support/rust/fetch-cargo-vendor.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/build-support/rust/fetch-cargo-vendor.nix b/pkgs/build-support/rust/fetch-cargo-vendor.nix
index 8d554a8dc3e2..b061a35ec7d7 100644
--- a/pkgs/build-support/rust/fetch-cargo-vendor.nix
+++ b/pkgs/build-support/rust/fetch-cargo-vendor.nix
@@ -92,8 +92,7 @@ let
       dontInstall = true;
       dontFixup = true;
 
-      outputHash = hash;
-      outputHashAlgo = if hash == "" then "sha256" else null;
+      outputHash = if hash == "" then lib.fakeHash else hash;
       outputHashMode = "recursive";
     }
     // removeAttrs args removedArgs
