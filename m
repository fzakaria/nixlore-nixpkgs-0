From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskellPackages.calligraphy: fix build
Date: Tue, 01 Dec 2026 13:53:57 +0000
Message-ID: <596119.patch.8450bf16e8c6@nixpkgs.nixlore.dev>
In-Reply-To: <596119@nixpkgs.nixlore.dev>
References: <596119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596119/commits/8450bf16e8c61dd3f813541d5621388f726a8720
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0106cf38dbccd2ec6624cc21efd7b99787a7ef2c)
---
 pkgs/development/haskell-modules/configuration-common.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 7e4840d703b8..fb779f5e75c1 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2112,6 +2112,14 @@ with haskellLib;
   # Too strict bound on hspec (<2.11)
   utf8-light = doJailbreak super.utf8-light;
 
+  calligraphy = appendPatches [
+    (fetchpatch {
+      name = "support-ghc-912.patch";
+      url = "https://github.com/jonascarpay/calligraphy/commit/c9460275cad58e98be590a4fe5d257722703ed7f.patch";
+      hash = "sha256-xxzOA6UlENKH000YYA1Hfkaov0Osc/lNb6Zw8IKd5U4=";
+    })
+  ] super.calligraphy;
+
   # BSON defaults to requiring network instead of network-bsd which is
   # required nowadays: https://github.com/mongodb-haskell/bson/issues/26
   bson = appendConfigureFlag "-f-_old_network" (
