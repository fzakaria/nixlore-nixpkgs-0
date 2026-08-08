From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/21] kde: filter out dependencies not available on build platform
Date: Sat, 08 Aug 2026 20:22:18 +0000
Message-ID: <550592.patch.b794ef3f9fff@nixpkgs.nixlore.dev>
In-Reply-To: <550592@nixpkgs.nixlore.dev>
References: <550592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550592/commits/b794ef3f9fffbd253063129ca51f3b15458b580a
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/lib/mk-kde-derivation.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/kde/lib/mk-kde-derivation.nix b/pkgs/kde/lib/mk-kde-derivation.nix
index 6635b6cf9dc0..13f3603a3b0d 100644
--- a/pkgs/kde/lib/mk-kde-derivation.nix
+++ b/pkgs/kde/lib/mk-kde-derivation.nix
@@ -79,10 +79,13 @@ in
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
 
   traceDuplicateDeps =
     attrName: attrValue:
