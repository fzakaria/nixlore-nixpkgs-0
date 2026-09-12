From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] steel: use STEEL_SEARCH_PATHS instead of STEEL_HOME
Date: Sat, 12 Sep 2026 22:44:15 +0000
Message-ID: <562709.patch.6bff6bfc4796@nixpkgs.nixlore.dev>
In-Reply-To: <562709@nixpkgs.nixlore.dev>
References: <562709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562709/commits/6bff6bfc4796ddf1b87dfd6c1d0c30cfe490646b
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrap binaries with --prefix STEEL_SEARCH_PATHS so multiple cogs
directories can be combined, rather than overwriting STEEL_HOME
with --set-default. Also deduplicate the wrapProgram calls using
lib.concatMapStringsSep.
---
 pkgs/by-name/st/steel/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/st/steel/package.nix b/pkgs/by-name/st/steel/package.nix
index a4a2417564f2..4e2cdccbb82f 100644
--- a/pkgs/by-name/st/steel/package.nix
+++ b/pkgs/by-name/st/steel/package.nix
@@ -89,12 +89,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --zsh <($out/bin/steel completions zsh)
   '';
 
-  postFixup = ''
-    wrapProgram $out/bin/steel --set-default STEEL_HOME "$out/lib/steel"
-    wrapProgram $out/bin/steel-language-server --set-default STEEL_HOME "$out/lib/steel"
-    wrapProgram $out/bin/forge --set-default STEEL_HOME "$out/lib/steel"
-    wrapProgram $out/bin/cargo-steel-lib --set-default STEEL_HOME "$out/lib/steel"
-  '';
+  postFixup =
+    lib.concatMapStringsSep "\n"
+      (bin: ''wrapProgram "$out/bin/${bin}" --prefix SEARCH_STEEL_PATHS : "$out/lib/steel/cogs"'')
+      [
+        "cargo-steel-lib"
+        "forge"
+        "steel"
+        "steel-language-server"
+      ];
 
   env = {
     OPENSSL_NO_VENDOR = true;
