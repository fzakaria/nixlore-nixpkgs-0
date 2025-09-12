From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/16] pkgs/top-level/metrics.nix: use the eval-system parameter to target a specific system
Date: Fri, 12 Sep 2025 21:11:04 +0000
Message-ID: <442477.patch.e35ab56228ac@nixpkgs.nixlore.dev>
In-Reply-To: <442477@nixpkgs.nixlore.dev>
References: <442477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442477/commits/e35ab56228ac9027e54c3eae9267fab48aaccd95
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/metrics.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/top-level/metrics.nix b/pkgs/top-level/metrics.nix
index 6bd2be765950..29d66e2c5da8 100644
--- a/pkgs/top-level/metrics.nix
+++ b/pkgs/top-level/metrics.nix
@@ -2,6 +2,7 @@
 
 let
   inherit (pkgs) lib stdenvNoCC;
+  evalSystem = "x86_64-linux";
 in
 
 stdenvNoCC.mkDerivation {
@@ -9,7 +10,7 @@ stdenvNoCC.mkDerivation {
 
   # Use structured attrs to pass in relevant information.
   __structuredAttrs = true;
-  inherit nixpkgs;
+  inherit evalSystem nixpkgs;
 
   nativeBuildInputs = map lib.getBin [
     pkgs.nix
@@ -81,16 +82,16 @@ stdenvNoCC.mkDerivation {
       echo "$name.values $values" >> $out/nix-support/hydra-metrics
     }
 
-    run nixos.smallContainer nix-instantiate --dry-run "$release" -A closures.smallContainer.x86_64-linux --show-trace
-    run nixos.kde nix-instantiate --dry-run "$release" -A closures.kde.x86_64-linux --show-trace
-    run nixos.lapp nix-instantiate --dry-run "$release" -A closures.lapp.x86_64-linux --show-trace
-    run nix-env.qa nix-env -f "$nixpkgs" -qa
-    run nix-env.qaDrv nix-env -f "$nixpkgs" -qa --drv-path --meta --xml
+    run nixos.smallContainer nix-instantiate --option eval-system "$evalSystem" --dry-run "$release" -A closures.smallContainer.x86_64-linux --show-trace
+    run nixos.kde nix-instantiate --option eval-system "$evalSystem" --dry-run "$release" -A closures.kde.x86_64-linux --show-trace
+    run nixos.lapp nix-instantiate --option eval-system "$evalSystem" --dry-run "$release" -A closures.lapp.x86_64-linux --show-trace
+    run nix-env.qa nix-env --option eval-system "$evalSystem" -f "$nixpkgs" -qa
+    run nix-env.qaDrv nix-env --option eval-system "$evalSystem" -f "$nixpkgs" -qa --drv-path --meta --xml
 
     # It's slightly unclear which of the set to track: qaCount, qaCountDrv, qaCountBroken.
-    num="$(nix-env -f "$nixpkgs" -qa | wc -l)"
+    num="$(nix-env --option eval-system "$evalSystem" -f "$nixpkgs" -qa | wc -l)"
     echo "nix-env.qaCount $num" >> $out/nix-support/hydra-metrics
-    qaCountDrv="$(nix-env -f "$nixpkgs" -qa --drv-path | wc -l)"
+    qaCountDrv="$(nix-env --option eval-system "$evalSystem" -f "$nixpkgs" -qa --drv-path | wc -l)"
     num="$((num - $qaCountDrv))"
     echo "nix-env.qaCountBroken $num" >> $out/nix-support/hydra-metrics
 
