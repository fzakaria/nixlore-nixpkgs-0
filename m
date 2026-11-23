From: "David Morgan" <djm_uk@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghostel: 0.59.0 -> 0.67.0; add deejayem to maintainers
Date: Mon, 23 Nov 2026 17:29:29 +0000
Message-ID: <592200.patch.af2affb8ad02@nixpkgs.nixlore.dev>
In-Reply-To: <592200@nixpkgs.nixlore.dev>
References: <592200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592200/commits/af2affb8ad02c5985632d4dc4a26b9aceccd2e37
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual-packages/ghostel/package.nix               | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
index 31d4619c0a3e..41d4e4353111 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
@@ -4,7 +4,7 @@
   melpaBuild,
   nix-update-script,
   stdenv,
-  zig_0_16,
+  zig_0_17,
   emacs,
   xcbuild,
 }:
@@ -58,21 +58,21 @@ in
 melpaBuild (finalAttrs: {
   pname = "ghostel";
 
-  version = "0.59.0";
+  version = "0.67.0";
 
   src = fetchFromGitHub {
     owner = "dakra";
     repo = "ghostel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1eIMfkPrczsirteuN3uM4axj8ZW3pt0TpPG+Lpos2uU=";
+    hash = "sha256-GjS6SYoCwmRrP2P7SOFTtStHDPtuy6Uq52Sug8eYfYE=";
   };
 
   # these can be put into mkModule, but we put them here to ease user overrideAttrs
-  zig = zig_0_16;
+  zig = zig_0_17;
   zigDeps = finalAttrs.zig.fetchDeps {
     inherit (finalAttrs) src pname version;
     fetchAll = true;
-    hash = "sha256-BZzOCIY/3kkpYN115YLeu8snFqW77cJBXF+z+cpNYLk=";
+    hash = "sha256-3pDE8/KCzHR08VqAHJR6rdMOGARCyH0tc5UTOeCvs14=";
   };
 
   files = ''
@@ -102,6 +102,7 @@ melpaBuild (finalAttrs: {
     homepage = "https://github.com/dakra/ghostel";
     description = "Terminal emulator powered by libghostty";
     maintainers = with lib.maintainers; [
+      deejayem
       rohan-datar
       vonfry
     ];
