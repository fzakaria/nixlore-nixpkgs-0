From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] haskellPackages.stm-containers: patch for quickcheck-instances 0.4
Date: Sat, 21 Nov 2026 12:32:30 +0000
Message-ID: <591265.patch.57cf88f7dad7@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/57cf88f7dad7b5f1c53adf61203e5db06563fc7d
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/haskell-modules/configuration-common.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 1578c21774df..aac8d95b8d5a 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1118,6 +1118,15 @@ with haskellLib;
   # https://github.com/mchav/snappy-hs/issues/2
   snappy-hs = doJailbreak super.snappy-hs;
 
+  stm-containers = appendPatches [
+    # https://github.com/nikita-volkov/stm-containers/pull/37
+    (pkgs.fetchpatch {
+      name = "support-quickcheck-instances-0.4";
+      url = "https://github.com/nikita-volkov/stm-containers/commit/d6cd19a51f879b2a91a0dd6aa86e3c32db3cd795.patch";
+      hash = "sha256-G3me5v2CsYgu9uKzcvFzilh06M8nmDoZxW6T+XilBKw";
+    })
+  ] super.stm-containers;
+
   # https://github.com/joeyadams/haskell-stm-delay/issues/3
   stm-delay = dontCheck super.stm-delay;
 
