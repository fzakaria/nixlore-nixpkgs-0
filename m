From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] kde: filter out dependencies not available on build platform
Date: Sun, 09 Aug 2026 16:05:03 +0000
Message-ID: <550837.patch.adffa1352f54@nixpkgs.nixlore.dev>
In-Reply-To: <550837@nixpkgs.nixlore.dev>
References: <550837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550837/commits/adffa1352f54747d5b94963fef5f96a660fc6739
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/lib/mk-kde-derivation.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/kde/lib/mk-kde-derivation.nix b/pkgs/kde/lib/mk-kde-derivation.nix
index 20ccc149995d..9722380603b6 100644
--- a/pkgs/kde/lib/mk-kde-derivation.nix
+++ b/pkgs/kde/lib/mk-kde-derivation.nix
@@ -74,10 +74,13 @@ in
 let
   depNames = dependencies.${pname} or [ ];
   filteredDepNames = builtins.filter (dep: !(builtins.elem dep excludeDependencies)) depNames;
+  availableDepNames = builtins.filter (
+    dep: lib.meta.availableOn stdenv.hostPlatform self.${dep}
+  ) filteredDepNames;
 
   # FIXME(later): this is wrong for cross, some of these things really need to go into nativeBuildInputs,
   # but cross is currently very broken anyway, so we can figure this out later.
-  deps = map (dep: self.${dep}) filteredDepNames;
+  deps = map (dep: self.${dep}) availableDepNames;
   pyDeps = builtins.concatMap (dep: if dep ? python then [ dep.python ] else [ ]) deps;
 
   traceDuplicateDeps =
