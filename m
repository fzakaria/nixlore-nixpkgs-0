From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cachix: move to by-name
Date: Sat, 29 Nov 2025 12:42:30 +0000
Message-ID: <466253.patch.cb13c5c73500@nixpkgs.nixlore.dev>
In-Reply-To: <466253@nixpkgs.nixlore.dev>
References: <466253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466253/commits/cb13c5c73500dcf5c723519acadf4cd333c7c2b7
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cachix/package.nix | 9 +++++++++
 pkgs/top-level/all-packages.nix    | 6 ------
 2 files changed, 9 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/ca/cachix/package.nix

diff --git a/pkgs/by-name/ca/cachix/package.nix b/pkgs/by-name/ca/cachix/package.nix
new file mode 100644
index 000000000000..dff824ded55c
--- /dev/null
+++ b/pkgs/by-name/ca/cachix/package.nix
@@ -0,0 +1,9 @@
+{
+  lib,
+  haskellPackages,
+}:
+(lib.getBin haskellPackages.cachix).overrideAttrs (old: {
+  meta = (old.meta or { }) // {
+    mainProgram = old.meta.mainProgram or "cachix";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 797c1f089bbd..39d50986062f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6912,12 +6912,6 @@ with pkgs;
     c-blosc2
     ;
 
-  cachix = (lib.getBin haskellPackages.cachix).overrideAttrs (old: {
-    meta = (old.meta or { }) // {
-      mainProgram = old.meta.mainProgram or "cachix";
-    };
-  });
-
   niv = lib.getBin (haskell.lib.compose.justStaticExecutables haskellPackages.niv);
 
   ormolu = lib.getBin (haskell.lib.compose.justStaticExecutables haskellPackages.ormolu);
