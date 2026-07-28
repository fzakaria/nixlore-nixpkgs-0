From: "Vonfry" <dev@vonfry.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.ghostel: 0.45.0 -> 0.47.0
Date: Tue, 28 Jul 2026 11:31:47 +0000
Message-ID: <546637.patch.78f9fbc2273f@nixpkgs.nixlore.dev>
In-Reply-To: <546637@nixpkgs.nixlore.dev>
References: <546637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546637/commits/78f9fbc2273f534abe17222a5319b616ba946e47
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual-packages/ghostel/package.nix            | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
index dd05dcbf35ce..1e75beed8cd3 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
@@ -4,13 +4,13 @@
   melpaBuild,
   nix-update-script,
   stdenv,
-  zig_0_15,
+  zig_0_16,
   emacs,
   xcbuild,
 }:
 
 let
-  zig = zig_0_15;
+  zig = zig_0_16;
 
   mkModule =
     {
@@ -47,6 +47,10 @@ let
         cp -rLT ${finalAttrs.zigDeps} "$ZIG_GLOBAL_CACHE_DIR/p"
         chmod -R u+w "$ZIG_GLOBAL_CACHE_DIR/p"
       '';
+
+      strictDeps = true;
+
+      __structuredAttrs = true;
     });
 
   libExt = stdenv.hostPlatform.extensions.sharedLibrary;
@@ -54,20 +58,20 @@ in
 melpaBuild (finalAttrs: {
   pname = "ghostel";
 
-  version = "0.45.0";
+  version = "0.47.0";
 
   src = fetchFromGitHub {
     owner = "dakra";
     repo = "ghostel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SY8tF7KqhlP49lgCvwH6TbVbeY+/gWryK2HVLWoqbpA=";
+    hash = "sha256-/58tIIzE+5an5Iv5DgFpeKWoM6hq9idf1LhP2iFYv9w=";
   };
 
   # this can be put into mkModule, but we put it here to ease user overrideAttrs
   zigDeps = zig.fetchDeps {
     inherit (finalAttrs) src pname version;
     fetchAll = true;
-    hash = "sha256-yrVgiofdmVjTGJ+PGPGRCc8gb/JcEca1uAzIoPgHHqU=";
+    hash = "sha256-NcNp0FnMy6FfZ63+pwiTRCmJ8FIovJEOhNvxVr1+uSQ=";
   };
 
   files = ''
