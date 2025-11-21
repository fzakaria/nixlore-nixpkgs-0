From: "ryota2357" <noreply@ryota2357.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] happy: fix build on aarch64-darwin
Date: Fri, 21 Nov 2025 06:20:38 +0000
Message-ID: <463650.patch.2459765b5086@nixpkgs.nixlore.dev>
In-Reply-To: <463650@nixpkgs.nixlore.dev>
References: <463650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463650/commits/2459765b5086c746d16b20bcfd7824668574041f
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 15d6f79d95a0..89b005a176ae 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4830,7 +4830,14 @@ with pkgs;
 
   alex = haskell.lib.compose.justStaticExecutables haskellPackages.alex;
 
-  happy = haskell.lib.compose.justStaticExecutables haskellPackages.happy;
+  happy = haskell.lib.compose.justStaticExecutables (
+    haskell.lib.overrideCabal haskellPackages.happy (drv: {
+      postInstall = ''
+        remove-references-to -t ${haskellPackages.happy-lib} "''${!outputBin}/bin/happy"
+        ${drv.postInstall or ""}
+      '';
+    })
+  );
 
   hscolour = haskell.lib.compose.justStaticExecutables haskellPackages.hscolour;
 
