From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vikunja: 2.7.1 -> 2.8.0
Date: Thu, 05 Nov 2026 22:29:54 +0000
Message-ID: <583805.patch.ad82d367ce2b@nixpkgs.nixlore.dev>
In-Reply-To: <583805@nixpkgs.nixlore.dev>
References: <583805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583805/commits/ad82d367ce2ba74a0749df74214404d9b8f9f5d7
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/go-vikunja/vikunja/releases/tag/v2.8.0
https://vikunja.io/changelog/vikunja-2.8.0-was-released/

(cherry picked from commit e003b352c0f2addd8dff95597fd4890139ead21c)
---
 pkgs/by-name/vi/vikunja/frontend.nix | 2 +-
 pkgs/by-name/vi/vikunja/package.nix  | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/vi/vikunja/frontend.nix b/pkgs/by-name/vi/vikunja/frontend.nix
index 524d30e686f2..fb0612087014 100644
--- a/pkgs/by-name/vi/vikunja/frontend.nix
+++ b/pkgs/by-name/vi/vikunja/frontend.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     pnpm = pnpm_10_latest;
     fetcherVersion = 3;
-    hash = "sha256-sYExFie9w5lEzIx21Y6QNrdDAw0Bf3GWyosokIn1xhc=";
+    hash = "sha256-iL1+zo35XLfcWEi/lAJdSwMh90hXjO9kwD6vR+rQ6yQ=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/vi/vikunja/package.nix b/pkgs/by-name/vi/vikunja/package.nix
index aafc9a0cfd42..aaf4e5d6605c 100644
--- a/pkgs/by-name/vi/vikunja/package.nix
+++ b/pkgs/by-name/vi/vikunja/package.nix
@@ -27,13 +27,13 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "vikunja";
-  version = "2.7.1";
+  version = "2.8.0";
 
   src = fetchFromGitHub {
     owner = "go-vikunja";
     repo = "vikunja";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-2al0tCOrqHrbAO+sEXFq3F/Z9OxWhsMhI0/pRjUSE/o=";
+    hash = "sha256-tDroq5hpRd9f3TLvchPtOzEqa5SbpVR39j5A+vT6KRA=";
   };
 
   nativeBuildInputs =
@@ -54,7 +54,7 @@ buildGoModule (finalAttrs: {
       writableTmpDirAsHomeHook
     ];
 
-  vendorHash = "sha256-KNULERGXkog/W3kGck+B/kwN4+CZxqavvI0RKYIj/V4=";
+  vendorHash = "sha256-MSYOufpQKQ96LqjSLOAOHq6Xlrx8gfYTZ9PhEEFyu0U=";
 
   frontend = callPackage ./frontend.nix {
     inherit (finalAttrs) src version;
