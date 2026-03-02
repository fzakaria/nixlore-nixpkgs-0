From: "S0AndS0" <strangerthanbland@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] TODO: squash this commit too after corrections
Date: Mon, 02 Mar 2026 23:39:56 +0000
Message-ID: <496013.patch.1457fdea848f@nixpkgs.nixlore.dev>
In-Reply-To: <496013@nixpkgs.nixlore.dev>
References: <496013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496013/commits/1457fdea848f82e4ebe0ff245a342309e0241a06
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Warn: `basicsr` really needs to be restricted to Python version 3.12
exactly, not at least, but I failed to find anything that explicit which
also doesn't cause issues with finding it as a dependency
---
 pkgs/top-level/python-packages.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d4109026e028..89906d75ccc5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1834,11 +1834,7 @@ self: super: with self; {
 
   basiciw = callPackage ../development/python-modules/basiciw { };
 
-  basicsr =
-    if (pythonAtLeast "3.12" && !pythonOlder "3.12") then
-      null
-    else
-      callPackage ../development/python-modules/basicsr { };
+  basicsr = callPackage ../development/python-modules/basicsr { };
 
   batchgenerators = callPackage ../development/python-modules/batchgenerators { };
 
@@ -11473,6 +11469,8 @@ self: super: with self; {
     }
   );
 
+  opennsfw2 = callPackage ../development/python-modules/opennsfw2 { };
+
   openpaperwork-core = callPackage ../applications/office/paperwork/openpaperwork-core.nix { };
 
   openpaperwork-gtk = callPackage ../applications/office/paperwork/openpaperwork-gtk.nix { };
@@ -13696,6 +13694,8 @@ self: super: with self; {
 
   pygpgme = callPackage ../development/python-modules/pygpgme { };
 
+  pygrabber = callPackage ../development/python-modules/pygrabber { };
+
   pygraphviz = callPackage ../development/python-modules/pygraphviz { inherit (pkgs) graphviz; };
 
   pygreat = callPackage ../development/python-modules/pygreat { };
