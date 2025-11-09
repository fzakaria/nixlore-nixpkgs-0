From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@cachix.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: include nixpkgs-unstable release-critical jobs in nixos-unstable
Date: Sun, 09 Nov 2025 16:26:25 +0000
Message-ID: <460097.patch.d8df53cc1faf@nixpkgs.nixlore.dev>
In-Reply-To: <460097@nixpkgs.nixlore.dev>
References: <460097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460097/commits/d8df53cc1faf17f59e92f27ae95dc76bf969d939
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, the `unstable` attribute was explicitly removed since 2013
(commit 5c1f8cbc70cd) to avoid potential redundancy. However, including it
ensures that  packages that block nixpkgs-unstable also block nixos-unstable.
---
 nixos/release-combined.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index ec2772470689..2ee1cc354848 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -43,12 +43,12 @@ rec {
     }
   );
 
-  nixpkgs = removeAttrs (removeMaintainers (
+  nixpkgs = removeMaintainers (
     import ../pkgs/top-level/release.nix {
       inherit supportedSystems;
       nixpkgs = nixpkgsSrc;
     }
-  )) [ "unstable" ];
+  );
 
   tested =
     let
@@ -190,6 +190,8 @@ rec {
         (onFullSupported "nixpkgs.jdk")
         (onSystems [ "x86_64-linux" ] "nixpkgs.mesa_i686") # i686 sanity check + useful
         [
+          # Include all release-critical jobs from nixpkgs-unstable channel
+          "nixpkgs.unstable"
           "nixpkgs.tarball"
           "nixpkgs.release-checks"
         ]
