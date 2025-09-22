From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] idris2: Add updateScript
Date: Mon, 22 Sep 2025 02:21:07 +0000
Message-ID: <445120.patch.159c2cb8941f@nixpkgs.nixlore.dev>
In-Reply-To: <445120@nixpkgs.nixlore.dev>
References: <445120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445120/commits/159c2cb8941ff709a9a674f4fb321f3d16426c81
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/id/idris2/unwrapped.nix |  2 ++
 pkgs/by-name/id/idris2/update.nu     | 28 ++++++++++++++++++++++++++++
 2 files changed, 30 insertions(+)
 create mode 100755 pkgs/by-name/id/idris2/update.nu

diff --git a/pkgs/by-name/id/idris2/unwrapped.nix b/pkgs/by-name/id/idris2/unwrapped.nix
index 1aa7c86e9077..d932f720ba31 100644
--- a/pkgs/by-name/id/idris2/unwrapped.nix
+++ b/pkgs/by-name/id/idris2/unwrapped.nix
@@ -152,6 +152,8 @@ stdenv.mkDerivation (finalAttrs: {
         idris2-unwrapped = finalAttrs.finalPackage;
         extraPackages = f idris2Packages;
       };
+
+    updateScript = ./update.nu;
   };
 
   meta = {
diff --git a/pkgs/by-name/id/idris2/update.nu b/pkgs/by-name/id/idris2/update.nu
new file mode 100755
index 000000000000..c687b4646d6e
--- /dev/null
+++ b/pkgs/by-name/id/idris2/update.nu
@@ -0,0 +1,28 @@
+#!/usr/bin/env nix-shell
+#! nix-shell -I ./.
+#! nix-shell -i nu
+#! nix-shell -p nushell nix
+
+const PACKAGE = './pkgs/by-name/id/idris2/package.nix'
+
+def main [] {
+  let tag = http get "https://api.github.com/repos/idris-lang/Idris2/releases"
+    | sort-by -r created_at
+    | first
+    | get tag_name
+
+  print $"Newest version: ($tag)"
+
+  let hash = run-external "nix" "flake" "prefetch" "--json" $"github:idris-lang/Idris2/($tag)"
+    | from json
+    | get hash
+
+  let current_hash = nix eval -f ./. idris2.unwrapped.src.outputHash --json | from json
+  let current_version = nix eval -f ./. idris2.version --json | from json
+
+  $PACKAGE
+    | open
+    | str replace $current_version ($tag | str trim -c 'v')
+    | str replace $current_hash $hash
+    | save -f $PACKAGE
+}
