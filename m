From: "mangoiv" <contact@mangoiv.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] haskellPackages.fused-effects: jailbreak for inspection-testing >= 0.6
Date: Thu, 31 Jul 2025 10:49:01 +0000
Message-ID: <429810.patch.847899e52b79@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810/commits/847899e52b79d20a26009c76b474fe3f3fd36117
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 16f9dfef9e68..78b3aecfb25e 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -396,6 +396,10 @@ with haskellLib;
     };
   }) super.leveldb-haskell;
 
+  # 2025-08-08: Allow inspection-testing >= 0.6 in fused-effects' test-suite
+  # https://github.com/fused-effects/fused-effects/pull/466
+  fused-effects = doJailbreak super.fused-effects;
+
   # 2024-06-23: Hourglass is archived and had its last commit 6 years ago.
   # Patch is needed to add support for time 1.10, which is only used in the tests
   # https://github.com/vincenthz/hs-hourglass/pull/56
