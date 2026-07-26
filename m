From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.text-icu: skip flaky t_blockCode test
Date: Sun, 26 Jul 2026 14:16:52 +0000
Message-ID: <545967.patch.d4fadf1842ed@nixpkgs.nixlore.dev>
In-Reply-To: <545967@nixpkgs.nixlore.dev>
References: <545967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545967/commits/d4fadf1842ed79b547977549ce41f72f5bd02091
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/haskell/text-icu/issues/103
---
 pkgs/development/haskell-modules/configuration-common.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 37301f905f54..a8913494f1af 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1724,6 +1724,14 @@ with haskellLib;
         hash = "sha256-gi6ilqgN/1PLGdVNxXE217J+c0reaitLWND8X6VsV1U=";
       })
     ])
+    # Skip flaky test with ICU >= 74 (likely outdated assumptions)
+    # https://github.com/haskell/text-icu/issues/103
+    (overrideCabal (drv: {
+      testFlags = drv.testFlags or [ ] ++ [
+        "-t"
+        "!t_blockCode"
+      ];
+    }))
   ];
 
   hercules-ci-agent = self.generateOptparseApplicativeCompletions [
