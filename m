From: "Artem Leshchev" <matshch@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/36] haskellPackages.tasty-inspection-testing: propagate that it is broken on unsupported platforms
Date: Tue, 03 Nov 2026 23:21:23 +0000
Message-ID: <582880.patch.13fc3f60c194@nixpkgs.nixlore.dev>
In-Reply-To: <582880@nixpkgs.nixlore.dev>
References: <582880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582880/commits/13fc3f60c19447cd71bdf0d9e6b16f80eca8f5fb
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index e65b079280c0..2a152cc2c4a4 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -828,6 +828,11 @@ with haskellLib;
   subcategories = dontCheckIf self.inspection-testing.meta.broken super.subcategories;
   vec = dontCheckIf self.inspection-testing.meta.broken super.vec;
 
+  # inspection-testing doesn't work on all archs & ABIs
+  tasty-inspection-testing = overrideCabal (drv: {
+    broken = drv.broken or self.inspection-testing.meta.broken;
+  }) super.tasty-inspection-testing;
+
   # Too strict bounds on filepath, hpsec, tasty, tasty-quickcheck, transformers
   # https://github.com/illia-shkroba/pfile/issues/3
   pfile = doJailbreak super.pfile;
