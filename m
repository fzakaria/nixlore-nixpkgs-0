From: "Remy D. Farley" <one-d-wide@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pandoc: fix pandoc server
Date: Mon, 30 Mar 2026 16:03:08 +0000
Message-ID: <505036.patch.9d70452f4624@nixpkgs.nixlore.dev>
In-Reply-To: <505036@nixpkgs.nixlore.dev>
References: <505036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505036/commits/9d70452f4624f953515fa949986e6c43ff6f1131
X-GitHub-Login: one-d-wide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pandoc/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/pandoc/package.nix b/pkgs/by-name/pa/pandoc/package.nix
index 3fd7ed8e9150..4fdd3b6e89f6 100644
--- a/pkgs/by-name/pa/pandoc/package.nix
+++ b/pkgs/by-name/pa/pandoc/package.nix
@@ -11,12 +11,20 @@
 let
   # Since pandoc 3.0 the pandoc binary resides in the pandoc-cli package.
   static = haskell.lib.compose.justStaticExecutables pandoc-cli;
-  pandoc-cli = selectPandocCLI haskellPackages;
+  pandoc-cli = (selectPandocCLI haskellPackages).overrideScope (
+    final: prev:
+    prev
+    // {
+      pandoc = haskell.lib.compose.overrideCabal (drv: {
+        configureFlags = drv.configureFlags or [ ] ++ [ "-fembed_data_files" ];
+        buildDepends = drv.buildDepends or [ ] ++ [ prev.file-embed ];
+        enableSeparateDataOutput = false;
+      }) prev.pandoc;
+    }
+  );
 
 in
 (haskell.lib.compose.overrideCabal (drv: {
-  configureFlags = drv.configureFlags or [ ] ++ [ "-fembed_data_files" ];
-  buildDepends = drv.buildDepends or [ ] ++ [ pandoc-cli.scope.file-embed ];
   buildTools = (drv.buildTools or [ ]) ++ [
     removeReferencesTo
     installShellFiles
