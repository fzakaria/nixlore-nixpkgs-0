From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tests.pnpm: fix hashes
Date: Tue, 03 Nov 2026 11:31:30 +0000
Message-ID: <582645.patch.3e69b07a5a8d@nixpkgs.nixlore.dev>
In-Reply-To: <582645@nixpkgs.nixlore.dev>
References: <582645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582645/commits/3e69b07a5a8db45c0b7d3675685388acfaad0ef9
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These were broken by 34ce8802f0c416f14ecaffd5e6ec5b9245af7563.

Not-cherry-picked-because: hashes are correct on master
---
 pkgs/test/pnpm/default.nix                     | 8 ++++----
 pkgs/test/pnpm/pnpm-fixup-state-db/default.nix | 2 +-
 pkgs/test/pnpm/pnpm_11_v3/default.nix          | 2 +-
 3 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/test/pnpm/default.nix b/pkgs/test/pnpm/default.nix
index 9ff63cb37498..28a2948da4d4 100644
--- a/pkgs/test/pnpm/default.nix
+++ b/pkgs/test/pnpm/default.nix
@@ -13,24 +13,24 @@
     pnpm = pnpm_11;
     fetcherVersion = 4;
     enableGlobalVirtualStore = false;
-    pnpmDepsHash = "sha256-/CwMd6V9Bp2kZASbbJQaNOG1ksbfuOQbwPs0p+zgn1E=";
+    pnpmDepsHash = "sha256-jT7VRHQh3txgiX0Kbya4oMzZck2rxjrFGSddUWZyfNM=";
   };
   pnpm_12_v4 = callPackage ./integration/default.nix {
     pnpm = pnpm_12;
     fetcherVersion = 4;
     enableGlobalVirtualStore = false;
-    pnpmDepsHash = "sha256-P7cooRuXXB3qmSrw6nrWooM7HBTTtKpA/1H19YwZ6Ys=";
+    pnpmDepsHash = "sha256-4oBTHX0kewsdEK5+xodf+pcO8JOEVXq+VvvpbbyTJYM=";
   };
   pnpm_12_v5 = callPackage ./integration/default.nix {
     pnpm = pnpm_12;
     fetcherVersion = 5;
     enableGlobalVirtualStore = false;
-    pnpmDepsHash = "sha256-5RGwG+P1C6XilXwvoeCYPBGAVCNp6puXMgV4CNNCzUw=";
+    pnpmDepsHash = "sha256-Ou2RWj/ddu6qGqRDGF8cx94N6IiH8NxNmxcI0cBGzdM=";
   };
   pnpm_12_v5_gvs = callPackage ./integration/default.nix {
     pnpm = pnpm_12;
     fetcherVersion = 5;
     enableGlobalVirtualStore = true;
-    pnpmDepsHash = "sha256-5RGwG+P1C6XilXwvoeCYPBGAVCNp6puXMgV4CNNCzUw=";
+    pnpmDepsHash = "sha256-Ou2RWj/ddu6qGqRDGF8cx94N6IiH8NxNmxcI0cBGzdM=";
   };
 }
diff --git a/pkgs/test/pnpm/pnpm-fixup-state-db/default.nix b/pkgs/test/pnpm/pnpm-fixup-state-db/default.nix
index f4c47ae00efa..2dd5de8c3faf 100644
--- a/pkgs/test/pnpm/pnpm-fixup-state-db/default.nix
+++ b/pkgs/test/pnpm/pnpm-fixup-state-db/default.nix
@@ -19,5 +19,5 @@ testers.runCommand {
     cp ./store/index.db $out
   '';
 
-  hash = "sha256-tjpKgdMvDcs0X65PENIsiHELYPzVupEH3jS4PyLsF40=";
+  hash = "sha256-BgIrbZRsJQJP8pEpCUsz7193zYW5eje0kE5jMgaSbw8=";
 }
diff --git a/pkgs/test/pnpm/pnpm_11_v3/default.nix b/pkgs/test/pnpm/pnpm_11_v3/default.nix
index fb07efe96667..94eae7932c9b 100644
--- a/pkgs/test/pnpm/pnpm_11_v3/default.nix
+++ b/pkgs/test/pnpm/pnpm_11_v3/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 3;
-    hash = "sha256-+Vrv5ZiVIARDZrR5/4OYRmaecQQZmcZFtMjK4qhXKb8=";
+    hash = "sha256-KN94Kmu54OdNLnRThpAALK05rQNnnBIngwK01X/kw8Q=";
   };
 
   nativeBuildInputs = [
