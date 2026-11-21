From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] haskellPackages.yarn-lock: allow quickcheck-instances >= 0.4
Date: Sat, 21 Nov 2026 12:32:36 +0000
Message-ID: <591265.patch.bac978e34c99@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/bac978e34c99d6c0be4b32a1638e43e7cc591369
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix          | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 3dbefad962a5..428e920ac825 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2212,6 +2212,17 @@ with haskellLib;
   # Overwrite the build cores
   raaz = disableParallelBuilding super.raaz;
 
+  # Allow quickcheck-instances >= 0.4
+  yarn-lock = appendPatches [
+    (pkgs.fetchpatch {
+      name = "yarn-lock-quickcheck-instances-0.4.patch";
+      url = "https://github.com/Profpatsch/yarn2nix/commit/20515b453828b9f5483979d38aa7160dae0dee7d.patch";
+      relative = "yarn-lock";
+      hash = "sha256-z/hTfEekTZZn7P0Fg4sW8TaIv+uXBeJAFbt1UtL8p/Y=";
+      excludes = [ "package.yaml" ];
+    })
+  ] super.yarn-lock;
+
   # Test suite uses SHA as a point of comparison which doesn't
   # succeeds its own test suite on 32bit:
   # https://github.com/GaloisInc/SHA/issues/16
