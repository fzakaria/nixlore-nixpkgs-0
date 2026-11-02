From: "cottand" <nico.dc@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nomad_1_9: remove
Date: Mon, 02 Nov 2026 23:13:18 +0000
Message-ID: <582456.patch.a7c3edfb1f42@nixpkgs.nixlore.dev>
In-Reply-To: <582456@nixpkgs.nixlore.dev>
References: <582456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582456/commits/a7c3edfb1f42140e9a96d4236095ca188ecb7491
X-GitHub-Login: cottand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/nomad/default.nix             | 12 ------------
 pkgs/top-level/all-packages.nix                      |  1 -
 2 files changed, 13 deletions(-)

diff --git a/pkgs/applications/networking/cluster/nomad/default.nix b/pkgs/applications/networking/cluster/nomad/default.nix
index f737c8f68590..8bb7536a0254 100644
--- a/pkgs/applications/networking/cluster/nomad/default.nix
+++ b/pkgs/applications/networking/cluster/nomad/default.nix
@@ -131,16 +131,4 @@ rec {
       export PATH="$PATH:$NIX_BUILD_TOP/go/bin"
     '';
   };
-
-  nomad_1_9 = generic {
-    buildGoModule = buildGo126Module;
-    version = "1.9.7";
-    hash = "sha256-U02H6DPr1friQ9EwqD/wQnE2Fm20OE5xNccPDJfnsqI=";
-    vendorHash = "sha256-9GnwqkexJAxrhW9yJFaDTdSaZ+p+/dcMuhlusp4cmyw=";
-    license = lib.licenses.bsl11;
-    passthru.tests.nomad = nixosTests.nomad;
-    preCheck = ''
-      export PATH="$PATH:$NIX_BUILD_TOP/go/bin"
-    '';
-  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fc80a548b592..3093ece7d19e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2433,7 +2433,6 @@ with pkgs;
 
   inherit (callPackages ../applications/networking/cluster/nomad { })
     nomad
-    nomad_1_9
     nomad_1_10
     nomad_1_11
     nomad_2_0
