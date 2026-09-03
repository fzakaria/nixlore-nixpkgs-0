From: "Manuel Hutter" <manuel@hutter.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] omnissa-horizon-client: Rename horizon-eucusbarbitrator to match upstream
Date: Thu, 03 Sep 2026 14:56:49 +0000
Message-ID: <559544.patch.13393bfef8a4@nixpkgs.nixlore.dev>
In-Reply-To: <559544@nixpkgs.nixlore.dev>
References: <559544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559544/commits/13393bfef8a4d20fc0c9ae9c126b1ba2b2e4bcf1
X-GitHub-Login: mhutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This binary has been renamed by upstream back in 2024, but the nix
package was never properly updated.

This commit should restore the functionality of the usbarbitrator.

Signed-off-by: Manuel Hutter <manuel@hutter.io>
---
 pkgs/by-name/om/omnissa-horizon-client/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/om/omnissa-horizon-client/package.nix b/pkgs/by-name/om/omnissa-horizon-client/package.nix
index 4fb958b06d76..326a695f2683 100644
--- a/pkgs/by-name/om/omnissa-horizon-client/package.nix
+++ b/pkgs/by-name/om/omnissa-horizon-client/package.nix
@@ -24,7 +24,7 @@ let
   # The downloaded archive also contains ARM binaries, but these have not been tested.
 
   # For USB support, ensure that /var/run/omnissa/<YOUR-UID>
-  # exists and is owned by you. Then run omnissa-usbarbitrator as root.
+  # exists and is owned by you. Then run horizon-eucusbarbitrator as root.
 
   mainProgram = "horizon-client";
 
@@ -185,7 +185,7 @@ stdenv.mkDerivation {
     runHook preInstall
     mkdir -p $out/bin
     ln -s ${omnissaFHSUserEnv "horizon-client"}/bin/horizon-client $out/bin/
-    ln -s ${omnissaFHSUserEnv "omnissa-usbarbitrator"}/bin/omnissa-usbarbitrator $out/bin/
+    ln -s ${omnissaFHSUserEnv "horizon-eucusbarbitrator"}/bin/horizon-eucusbarbitrator $out/bin/
     runHook postInstall
   '';
 
