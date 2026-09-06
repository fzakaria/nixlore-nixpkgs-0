From: "Manuel Hutter" <manuel@hutter.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] omnissa-horizon-client: Rename horizon-eucusbarbitrator to match upstream
Date: Sun, 06 Sep 2026 00:38:18 +0000
Message-ID: <560367.patch.6d2e45417d48@nixpkgs.nixlore.dev>
In-Reply-To: <560367@nixpkgs.nixlore.dev>
References: <560367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560367/commits/6d2e45417d486ae1a8cb4f63576502e51ff5ae93
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This binary has been renamed by upstream back in 2024, but the nix
package was never properly updated.

This commit should restore the functionality of the usbarbitrator.

Signed-off-by: Manuel Hutter <manuel@hutter.io>
(cherry picked from commit 13393bfef8a4d20fc0c9ae9c126b1ba2b2e4bcf1)
---
 pkgs/by-name/om/omnissa-horizon-client/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/om/omnissa-horizon-client/package.nix b/pkgs/by-name/om/omnissa-horizon-client/package.nix
index bee428334191..aaebcdf51776 100644
--- a/pkgs/by-name/om/omnissa-horizon-client/package.nix
+++ b/pkgs/by-name/om/omnissa-horizon-client/package.nix
@@ -22,7 +22,7 @@ let
   # The downloaded archive also contains ARM binaries, but these have not been tested.
 
   # For USB support, ensure that /var/run/omnissa/<YOUR-UID>
-  # exists and is owned by you. Then run omnissa-usbarbitrator as root.
+  # exists and is owned by you. Then run horizon-eucusbarbitrator as root.
 
   mainProgram = "horizon-client";
 
@@ -152,7 +152,7 @@ stdenv.mkDerivation {
     runHook preInstall
     mkdir -p $out/bin
     ln -s ${omnissaFHSUserEnv "horizon-client"}/bin/horizon-client $out/bin/
-    ln -s ${omnissaFHSUserEnv "omnissa-usbarbitrator"}/bin/omnissa-usbarbitrator $out/bin/
+    ln -s ${omnissaFHSUserEnv "horizon-eucusbarbitrator"}/bin/horizon-eucusbarbitrator $out/bin/
     runHook postInstall
   '';
 
