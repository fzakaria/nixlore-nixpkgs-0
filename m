From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/29] Revert "haskellPackages.egison-pattern-src-th-mode: remove jailbreak"
Date: Fri, 26 Dec 2025 11:09:51 +0000
Message-ID: <474305.patch.56ddb31ca48b@nixpkgs.nixlore.dev>
In-Reply-To: <474305@nixpkgs.nixlore.dev>
References: <474305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474305/commits/56ddb31ca48b62ec45fe42390d3a05d465679c05
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 6d7e41fa9a6202309ca9935800e57cf58fe1a7ef.

Reason for revert: we need  < 0.2.2 which requires this override.
---
 pkgs/development/haskell-modules/configuration-common.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 155e09153d5b..dddb9f3bb04c 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3129,6 +3129,11 @@ with haskellLib;
     (addTestToolDepends (with pkgs; [ z3 ]))
   ];
 
+  # 2025-04-09: jailbreak to allow mtl >= 2.3, template-haskell >= 2.17, text >= 1.3
+  egison-pattern-src-th-mode = warnAfterVersion "0.2.1.2" (
+    doJailbreak super.egison-pattern-src-th-mode
+  );
+
   # 2025-04-09: jailbreak to allow base >= 4.17, hasql >= 1.6, hasql-transaction-io >= 0.2
   hasql-streams-core = warnAfterVersion "0.1.0.0" (doJailbreak super.hasql-streams-core);
 
