From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] nordic: avoid .dev outputs propagation
Date: Fri, 20 Feb 2026 02:20:45 +0000
Message-ID: <492336.patch.378d1825bf97@nixpkgs.nixlore.dev>
In-Reply-To: <492336@nixpkgs.nixlore.dev>
References: <492336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492336/commits/378d1825bf977e2e4c491658aa23a29d4257ed46
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nordic/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/no/nordic/package.nix b/pkgs/by-name/no/nordic/package.nix
index 418d526e703b..9369f13e7d9a 100644
--- a/pkgs/by-name/no/nordic/package.nix
+++ b/pkgs/by-name/no/nordic/package.nix
@@ -149,13 +149,11 @@ stdenvNoCC.mkDerivation {
   '';
 
   postFixup = ''
-    # Propagate sddm theme dependencies to user env otherwise sddm
-    # does not find them. Putting them in buildInputs is not enough.
-
     mkdir -p $sddm/nix-support
 
-    printWords ${kdePackages.breeze-icons} ${kdePackages.libplasma} ${kdePackages.plasma-workspace} \
-      >> $sddm/nix-support/propagated-user-env-packages
+    # avoid .dev outputs propagation
+    printWords ${kdePackages.breeze-icons.out} ${kdePackages.libplasma.out} ${kdePackages.plasma-workspace.out} \
+      >> $sddm/nix-support/propagated-build-inputs
   '';
 
   meta = {
