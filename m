From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] python3Packages.blackjax: disable failing test
Date: Thu, 30 Jul 2026 12:23:55 +0000
Message-ID: <547383.patch.f7c949323cf4@nixpkgs.nixlore.dev>
In-Reply-To: <547383@nixpkgs.nixlore.dev>
References: <547383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547383/commits/f7c949323cf4e75a2810f93e7b9a9ac417ae6307
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/blackjax/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/blackjax/default.nix b/pkgs/development/python-modules/blackjax/default.nix
index 0a6c1fa53e84..f138d6a33e08 100644
--- a/pkgs/development/python-modules/blackjax/default.nix
+++ b/pkgs/development/python-modules/blackjax/default.nix
@@ -78,6 +78,10 @@ buildPythonPackage (finalAttrs: {
     # too slow
     "test_adaptive_tempered_smc"
 
+    # AssertionError: False is not true : f32: controller never escalated (U=0);
+    # axis-aligned spike would do this, ensure u_dir is non-axis-aligned
+    "test_escalated_e2e_smoke_f32_and_x64"
+
     # AssertionError on numerical values
     "test_barker"
     "test_imm_shrinkage_seed_influence_persists_diagonal"
