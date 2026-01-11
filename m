From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cariddi: migrate to finalAttrs
Date: Sun, 11 Jan 2026 17:12:07 +0000
Message-ID: <479095.patch.08ba954e7223@nixpkgs.nixlore.dev>
In-Reply-To: <479095@nixpkgs.nixlore.dev>
References: <479095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479095/commits/08ba954e7223d5bd0726150a8ae6af898942c747
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cariddi/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ca/cariddi/package.nix b/pkgs/by-name/ca/cariddi/package.nix
index 4612831933bc..518bdc61478c 100644
--- a/pkgs/by-name/ca/cariddi/package.nix
+++ b/pkgs/by-name/ca/cariddi/package.nix
@@ -4,14 +4,14 @@
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "cariddi";
   version = "1.4.5";
 
   src = fetchFromGitHub {
     owner = "edoardottt";
     repo = "cariddi";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-ULeG+TmpRbHT+GsEuEsSSCzlOwRzDzUZmPZNN7KZdrA=";
   };
 
@@ -25,9 +25,9 @@ buildGoModule rec {
   meta = {
     description = "Crawler for URLs and endpoints";
     homepage = "https://github.com/edoardottt/cariddi";
-    changelog = "https://github.com/edoardottt/cariddi/releases/tag/v${version}";
-    license = with lib.licenses; [ gpl3Plus ];
+    changelog = "https://github.com/edoardottt/cariddi/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "cariddi";
   };
-}
+})
