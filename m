From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter: remove no-op substitute call
Date: Mon, 30 Nov 2026 18:28:05 +0000
Message-ID: <595702.patch.7cb062e05b34@nixpkgs.nixlore.dev>
In-Reply-To: <595702@nixpkgs.nixlore.dev>
References: <595702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595702/commits/7cb062e05b346f28d5adcfea9fd59bdfb54dc591
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/package.nix b/pkgs/by-name/tr/tree-sitter/package.nix
index 6d920ca2e3c2..aab15ea2d343 100644
--- a/pkgs/by-name/tr/tree-sitter/package.nix
+++ b/pkgs/by-name/tr/tree-sitter/package.nix
@@ -17,7 +17,6 @@
   pkg-config,
   callPackage,
   linkFarm,
-  substitute,
   installShellFiles,
   buildPackages,
   cmake,
@@ -198,9 +197,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   patches = lib.optionals (!webUISupport) [
-    (substitute {
-      src = ./remove-web-interface.patch;
-    })
+    ./remove-web-interface.patch
     (fetchpatch {
       name = "feat: allow `-` in grammar names";
       url = "https://github.com/tree-sitter/tree-sitter/commit/7d3c32125379c1dc02f47277bcd4eceaac299bdb.diff";
