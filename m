From: "mangoiv" <contact@mangoiv.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] haskellPackages.selective: allow new QuickCheck
Date: Thu, 31 Jul 2025 10:49:02 +0000
Message-ID: <429810.patch.544876751623@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810/commits/54487675162345ab2e9f7715fed5e802733c0930
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 78b3aecfb25e..8bc7adf3477a 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -400,6 +400,10 @@ with haskellLib;
   # https://github.com/fused-effects/fused-effects/pull/466
   fused-effects = doJailbreak super.fused-effects;
 
+  # 2025-08-08: Allow QuickCheck > 2.16 in selective's test-suite
+  # https://github.com/snowleopard/selective/pull/81
+  selective = doJailbreak super.selective;
+
   # 2024-06-23: Hourglass is archived and had its last commit 6 years ago.
   # Patch is needed to add support for time 1.10, which is only used in the tests
   # https://github.com/vincenthz/hs-hourglass/pull/56
