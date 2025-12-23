From: "SpidFightFR" <spidfight@swisscows.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nzportable: 0-unstable-2024-09-11 -> 0-unstable-2025-09-25
Date: Tue, 23 Dec 2025 13:33:32 +0000
Message-ID: <473579.patch.ea2bf1602f03@nixpkgs.nixlore.dev>
In-Reply-To: <473579@nixpkgs.nixlore.dev>
References: <473579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473579/commits/ea2bf1602f03d90957b7af390df64596a388ef4a
X-GitHub-Login: SpidFightFR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit updates nzportable to the latest nightly build release. And fixes the build process that was broken until now - because of missing cmake flag
---
 pkgs/by-name/nz/nzportable/assets.nix | 4 ++--
 pkgs/by-name/nz/nzportable/fteqw.nix  | 5 +++--
 pkgs/by-name/nz/nzportable/quakec.nix | 4 ++--
 3 files changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/nz/nzportable/assets.nix b/pkgs/by-name/nz/nzportable/assets.nix
index 2f3bc507bead..3161c24a7af5 100644
--- a/pkgs/by-name/nz/nzportable/assets.nix
+++ b/pkgs/by-name/nz/nzportable/assets.nix
@@ -5,12 +5,12 @@
 }:
 stdenvNoCC.mkDerivation {
   pname = "nzp-assets";
-  version = "0-unstable-2024-09-28";
+  version = "0-unstable-2025-11-25";
 
   src = fetchFromGitHub {
     owner = "nzp-team";
     repo = "assets";
-    rev = "4a7b1b787061c1c7c17ab3b59a8e0e0f44c9546f";
+    rev = "96dd29602d6d8af0cce9208910e7ab68bfc95019";
     hash = "sha256-gCTC/76r0ITIDLIph9uivq0ZJGaPUmlBGizdCUxJrng=";
   };
 
diff --git a/pkgs/by-name/nz/nzportable/fteqw.nix b/pkgs/by-name/nz/nzportable/fteqw.nix
index 89ba5709e9d4..8be5ef62f08e 100644
--- a/pkgs/by-name/nz/nzportable/fteqw.nix
+++ b/pkgs/by-name/nz/nzportable/fteqw.nix
@@ -41,12 +41,12 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "nzp-fteqw";
-  version = "0-unstable-2024-09-11";
+  version = "0-unstable-2025-09-25";
 
   src = fetchFromGitHub {
     owner = "nzp-team";
     repo = "fteqw";
-    rev = "593345a7f03245fc45580ac252857e5db5105033";
+    rev = "f68a2b547d2dc4bf6886b922baa1bff487cc5038";
     hash = "sha256-ANDHh4PKh8fAvbBiiW47l1XeGOCes0Sg595+65NFG6w=";
   };
 
@@ -93,6 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "FTE_TOOL_IMAGE" false)
     (lib.cmakeBool "FTE_TOOL_QTV" false)
     (lib.cmakeBool "FTE_TOOL_MASTER" false)
+    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5")
   ];
 
   postInstall = ''
diff --git a/pkgs/by-name/nz/nzportable/quakec.nix b/pkgs/by-name/nz/nzportable/quakec.nix
index 7b219dac08f7..01578b2d131e 100644
--- a/pkgs/by-name/nz/nzportable/quakec.nix
+++ b/pkgs/by-name/nz/nzportable/quakec.nix
@@ -7,12 +7,12 @@
 }:
 stdenvNoCC.mkDerivation {
   pname = "nzp-quakec";
-  version = "0-unstable-2024-10-12";
+  version = "0-unstable-2025-11-26";
 
   src = fetchFromGitHub {
     owner = "nzp-team";
     repo = "quakec";
-    rev = "01e95c4dab91ce0e8b7387d2726d9ee307792ae7";
+    rev = "b1d7fec5a536b088283578866ade2c596f7928d0";
     hash = "sha256-h4llx3tzeoI1aHLokM7NqkZJWuo6rcrmWfb0pDQL+zM=";
   };
 
