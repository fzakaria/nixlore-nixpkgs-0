From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] caneda: fix build with cmake 4
Date: Tue, 04 Nov 2025 01:10:41 +0000
Message-ID: <458303.patch.81ff7c0634fa@nixpkgs.nixlore.dev>
In-Reply-To: <458303@nixpkgs.nixlore.dev>
References: <458303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458303/commits/81ff7c0634fa0762d5a19cb38e39befaa0793d1e
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/electronics/caneda/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/science/electronics/caneda/default.nix b/pkgs/applications/science/electronics/caneda/default.nix
index b99c2201ec09..757314931a2c 100644
--- a/pkgs/applications/science/electronics/caneda/default.nix
+++ b/pkgs/applications/science/electronics/caneda/default.nix
@@ -2,6 +2,7 @@
   mkDerivation,
   lib,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   qtbase,
   qttools,
@@ -20,6 +21,13 @@ mkDerivation rec {
     sha256 = "sha256-oE0cdOwufc7CHEFr3YU8stjg1hBGs4bemhXpNTCTpDQ=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://sources.debian.org/data/main/c/caneda/0.4.0-2/debian/patches/fix_cmake_minimum_version.patch";
+      hash = "sha256-MRkCA0GWcI6yEo4Ej+F67k0iNG1JHeLNhH0Rbz1QWoA=";
+    })
+  ];
+
   nativeBuildInputs = [ cmake ];
   buildInputs = [
     qtbase
