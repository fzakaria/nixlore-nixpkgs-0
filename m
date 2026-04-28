From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ueransim: 3.2.6 -> 3.2.8
Date: Tue, 28 Apr 2026 15:36:02 +0000
Message-ID: <514442.patch.6277515b34ce@nixpkgs.nixlore.dev>
In-Reply-To: <514442@nixpkgs.nixlore.dev>
References: <514442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514442/commits/6277515b34cedf609dd2552731726d4dd5330485
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6aae5e74f82931c3e7392bcf7b1ae482954bdb2f)
---
 pkgs/by-name/ue/ueransim/package.nix | 20 +++++---------------
 1 file changed, 5 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ue/ueransim/package.nix b/pkgs/by-name/ue/ueransim/package.nix
index d57896a7c0f8..54134d920615 100644
--- a/pkgs/by-name/ue/ueransim/package.nix
+++ b/pkgs/by-name/ue/ueransim/package.nix
@@ -7,30 +7,20 @@
   fetchpatch,
   lksctp-tools,
   iproute2,
-  unstableGitUpdater,
+  nix-update-script,
   makeWrapper,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "ueransim";
-  version = "3.2.6-unstable-2024-08-27";
+  version = "3.2.8";
 
   src = fetchFromGitHub {
     owner = "aligungr";
     repo = "ueransim";
-    rev = "528061fe10389876da58d3bd15e8cba6d7c152a9";
-    hash = "sha256-8OxJzEcpFT6e/nQw1VK9kBdw9ulXedCpUEaBxIAN9cA=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dnFGPEgnmbx+ehfeas1Imv8G7s8snd7P2h70E3PtmuY=";
   };
 
-  patches = [
-    # Fix gcc-15 build failure:
-    #   https://github.com/aligungr/UERANSIM/pull/777
-    (fetchpatch {
-      name = "gcc-15.patch";
-      url = "https://github.com/aligungr/UERANSIM/commit/8ffce535a11b63f688552c5c81f7d3ac793f47de.patch";
-      hash = "sha256-w2T7PTR/ELNf9sre/GoHqZQb9A8k54cTKoce/RZ7XCU=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -63,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateScript = unstableGitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Open source 5G UE and RAN (gNodeB) implementation";
