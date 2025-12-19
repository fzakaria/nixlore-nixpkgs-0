From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/27] mdbook-pandoc: prepare for structuredAttrs
Date: Fri, 19 Dec 2025 15:54:50 +0000
Message-ID: <472429.patch.e496ebdace60@nixpkgs.nixlore.dev>
In-Reply-To: <472429@nixpkgs.nixlore.dev>
References: <472429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472429/commits/e496ebdace6053624ca4aff1146e2cefde871a3b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdbook-pandoc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/md/mdbook-pandoc/package.nix b/pkgs/by-name/md/mdbook-pandoc/package.nix
index a5776acdf01e..51d25f543b6d 100644
--- a/pkgs/by-name/md/mdbook-pandoc/package.nix
+++ b/pkgs/by-name/md/mdbook-pandoc/package.nix
@@ -43,7 +43,7 @@ rustPlatform.buildRustPackage rec {
       ]
       ++ lib.optional stdenv.buildPlatform.isDarwin "pandoc::tests::five_item_deep_list";
     in
-    builtins.map (x: "--skip " + x) skippedTests;
+    builtins.map (x: "--skip=" + x) skippedTests;
 
   passthru = {
     wrapper = callPackage ./wrapper.nix { };
