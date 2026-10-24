From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] unsure: Use `finalAttrs` instead of `rec`
Date: Sat, 24 Oct 2026 19:15:16 +0000
Message-ID: <578447.patch.d10e23f29951@nixpkgs.nixlore.dev>
In-Reply-To: <578447@nixpkgs.nixlore.dev>
References: <578447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578447/commits/d10e23f29951800ab1a542a8343e18f8687ddafc
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unsure/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/un/unsure/package.nix b/pkgs/by-name/un/unsure/package.nix
index d00370342f12..5cf6839c6ded 100644
--- a/pkgs/by-name/un/unsure/package.nix
+++ b/pkgs/by-name/un/unsure/package.nix
@@ -4,7 +4,7 @@
   lib,
 }:
 
-buildDartApplication rec {
+buildDartApplication (finalAttrs: {
   pname = "unsure";
   version = "0.4.0-unstable-2025-04-15";
 
@@ -31,7 +31,7 @@ buildDartApplication rec {
   passthru.updateScript = ./update.sh;
 
   meta = {
-    changelog = "https://github.com/filiph/unsure/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/filiph/unsure/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     description = "Calculate with numbers you’re not sure about";
     downloadPage = "https://github.com/filiph/unsure";
     homepage = "https://filiph.github.io/unsure";
@@ -42,4 +42,4 @@ buildDartApplication rec {
       lib.maintainers.rksm
     ];
   };
-}
+})
