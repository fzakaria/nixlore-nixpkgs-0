From: "Marc Scholten" <marc@digitallyinduced.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.hasql-transaction: 1.2.2 -> 1.2.3.1
Date: Mon, 28 Sep 2026 14:08:32 +0000
Message-ID: <567888.patch.22ad9fab4b7d@nixpkgs.nixlore.dev>
In-Reply-To: <567888@nixpkgs.nixlore.dev>
References: <567888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567888/commits/22ad9fab4b7d5c275039aa64719ca957db4b314f
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hasql-mapping 0.1.1.0 requires hasql-transaction >= 1.2.3, which Stackage
Nightly does not pin yet, leaving ihp and ihp-ide DependencyFailed. 1.2.3.1
still works with the pinned hasql 1.10.3.7 and every other reverse dependency.

Co-authored-by: Haskell Agent (gpt-6-sol, medium) <agent@digitallyinduced.com>
Co-authored-by: Claude Opus 5 <noreply@anthropic.com>
Assisted-by: Haskell Agent (gpt-6-sol)
Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 pkgs/development/haskell-modules/configuration-nix.nix    | 1 +
 2 files changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 250ef3be7cc8..41bbd128dcca 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3003,6 +3003,9 @@ with haskellLib;
   # 2025-04-09: jailbreak to allow base >= 4.17, hasql >= 1.6, hasql-transaction-io >= 0.2
   hasql-streams-core = warnAfterVersion "0.1.0.0" (doJailbreak super.hasql-streams-core);
 
+  # 2026-09-28: hasql-mapping 0.1.1.0 needs hasql-transaction >= 1.2.3; remove at next Stackage bump.
+  hasql-transaction = doDistribute super.hasql-transaction_1_2_3_1;
+
   # 2025-04-09: jailbreak to allow bytestring >= 0.12, text >= 2.1
   pipes-text = warnAfterVersion "1.0.1" (doJailbreak super.pipes-text);
 
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index d013a0f461fa..2c0a6a4b66f2 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -1569,6 +1569,7 @@ builtins.intersectAttrs super {
   hasql-notifications_0_2_5_0 = dontCheck super.hasql-notifications_0_2_5_0;
   hasql-pool_1_4_2 = dontCheck super.hasql-pool_1_4_2;
   hasql-transaction_1_2_2 = dontCheck super.hasql-transaction_1_2_2;
+  hasql-transaction_1_2_3_1 = dontCheck super.hasql-transaction_1_2_3_1;
   postgresql-binary_0_15_0_1 = dontCheck super.postgresql-binary_0_15_0_1;
 
   users-postgresql-simple = lib.pipe super.users-postgresql-simple [
