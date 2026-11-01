From: "maralorn" <mail@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers/scripts/haskell: Fix transitive-broken-packages.nix
Date: Sun, 01 Nov 2026 13:01:35 +0000
Message-ID: <581743.patch.f10bb465c8ca@nixpkgs.nixlore.dev>
In-Reply-To: <581743@nixpkgs.nixlore.dev>
References: <581743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581743/commits/f10bb465c8cacece3bc82e843f7e91bfd9e3e326
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/557381 changed the semantics of config.allowBroken in a way which broke our override to ignore brokenness of packages.

It has now two problems:

1. allowBroken now (sometimes) affects the meta.broken flag of a package which breaks our logic.
2. It behaves inconsistent depending on how a package was marked broken.

This commit works around this by not using allowBroken. Instead it overrides the logic which converts broken packages to eval errors thus sidestepping both above problems.
---
 .../scripts/haskell/transitive-broken-packages.nix     | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/maintainers/scripts/haskell/transitive-broken-packages.nix b/maintainers/scripts/haskell/transitive-broken-packages.nix
index 890bec72663d..e0dfc0b92bca 100644
--- a/maintainers/scripts/haskell/transitive-broken-packages.nix
+++ b/maintainers/scripts/haskell/transitive-broken-packages.nix
@@ -14,7 +14,15 @@ let
       ) x
     );
   brokenDeps = lib.subtractLists (getEvaluating pkgs.haskellPackages) (
-    getEvaluating (nixpkgs { config.allowBroken = true; }).haskellPackages
+    getEvaluating
+      (nixpkgs {
+        config.problems.matchers = lib.mkForce [
+          {
+            kind = "broken";
+            handler = "ignore";
+          }
+        ];
+      }).haskellPackages
   );
 in
 ''
