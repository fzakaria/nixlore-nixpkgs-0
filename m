From: "Oscar Love" <olabradalove@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] readwise-cli: enable __structuredAttrs and fix npmDeps export
Date: Fri, 10 Apr 2026 17:08:13 +0000
Message-ID: <508682.patch.cb7d1f57c61f@nixpkgs.nixlore.dev>
In-Reply-To: <508682@nixpkgs.nixlore.dev>
References: <508682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508682/commits/cb7d1f57c61f4c254a30e86b88e92ab83e98eb34
X-GitHub-Login: o-love
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/readwise-cli/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/readwise-cli/package.nix b/pkgs/by-name/re/readwise-cli/package.nix
index 66f9aeae7a4a..c3e9b0707d6c 100644
--- a/pkgs/by-name/re/readwise-cli/package.nix
+++ b/pkgs/by-name/re/readwise-cli/package.nix
@@ -4,19 +4,23 @@
   lib,
 }:
 
-buildNpmPackage {
+buildNpmPackage (finalAttrs: {
+  __structuredAttrs = true;
+
   pname = "readwise-cli";
   version = "0.5.5";
 
   src = fetchFromGitHub {
     owner = "readwiseio";
     repo = "readwise-cli";
-    rev = "v0.5.5";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-oPyhsKyaZRogn5y1JIJH0js0yrk5E298QEpIC9/4xXc=";
   };
 
   npmDepsHash = "sha256-eupjqOEE77pNzY9DBJdYdDraJtUVhbojaG/QCW+m+jw=";
 
+  prePatch = "export npmDeps";
+
   meta = {
     description = "Command-line interface for Readwise and Reader";
     homepage = "https://github.com/readwiseio/readwise-cli";
@@ -26,4 +30,4 @@ buildNpmPackage {
     maintainers = with lib.maintainers; [ o-love ];
     platforms = lib.platforms.all;
   };
-}
+})
