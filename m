From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.agent-push-kit: skip the round-trip tests that never terminate
Date: Tue, 08 Dec 2026 14:44:51 +0000
Message-ID: <599364.patch.c8016741bd1b@nixpkgs.nixlore.dev>
In-Reply-To: <599364@nixpkgs.nixlore.dev>
References: <599364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599364/commits/c8016741bd1b6a809658dd59559a785473cdd34e
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 .../haskell-modules/configuration-common.nix       | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 384cc2e9246f..5bfede434469 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1146,6 +1146,20 @@ with haskellLib;
     ];
   }) super.stm-queue;
 
+  # Generating test values for the self-referential EventFilter model never terminates
+  agent-push-kit = overrideCabal (drv: {
+    testFlags = drv.testFlags or [ ] ++ [
+      "--skip"
+      "/JSON instances/EventFilter MimeJSON roundtrip (EQ)/"
+      "--skip"
+      "/JSON instances/FilterGroup MimeJSON roundtrip (EQ)/"
+      "--skip"
+      "/JSON instances/FilterNot MimeJSON roundtrip (EQ)/"
+      "--skip"
+      "/JSON instances/SearchEventsInput MimeJSON roundtrip (EQ)/"
+    ];
+  }) super.agent-push-kit;
+
   # Missing module.
   rematch = dontCheck super.rematch; # https://github.com/tcrayford/rematch/issues/5
 
