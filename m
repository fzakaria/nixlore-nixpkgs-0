From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/16] pkgs/top-level/metrics.nix: use __structuredAttrs
Date: Fri, 12 Sep 2025 21:11:00 +0000
Message-ID: <442477.patch.29db1d32be19@nixpkgs.nixlore.dev>
In-Reply-To: <442477@nixpkgs.nixlore.dev>
References: <442477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442477/commits/29db1d32be1964eefd223a974f733f261f32ec55
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/metrics.nix | 26 ++++++++++++++++----------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/pkgs/top-level/metrics.nix b/pkgs/top-level/metrics.nix
index 9b80d3d300e4..f1eff8e4c9ab 100644
--- a/pkgs/top-level/metrics.nix
+++ b/pkgs/top-level/metrics.nix
@@ -7,6 +7,10 @@ in
 stdenvNoCC.mkDerivation {
   name = "nixpkgs-metrics";
 
+  # Use structured attrs to pass in relevant information.
+  __structuredAttrs = true;
+  inherit nixpkgs;
+
   nativeBuildInputs = map lib.getBin [
     pkgs.nix
     pkgs.time
@@ -30,6 +34,8 @@ stdenvNoCC.mkDerivation {
   installPhase = ''
     runHook preInstall
 
+    release="$nixpkgs/nixos/release.nix"
+
     mkdir -p $out/nix-support
     touch $out/nix-support/hydra-build-products
 
@@ -71,26 +77,26 @@ stdenvNoCC.mkDerivation {
       echo "$name.values $values" >> $out/nix-support/hydra-metrics
     }
 
-    run nixos.smallContainer nix-instantiate --dry-run ${nixpkgs}/nixos/release.nix -A closures.smallContainer.x86_64-linux --show-trace
-    run nixos.kde nix-instantiate --dry-run ${nixpkgs}/nixos/release.nix -A closures.kde.x86_64-linux --show-trace
-    run nixos.lapp nix-instantiate --dry-run ${nixpkgs}/nixos/release.nix -A closures.lapp.x86_64-linux --show-trace
-    run nix-env.qa nix-env -f ${nixpkgs} -qa
-    run nix-env.qaDrv nix-env -f ${nixpkgs} -qa --drv-path --meta --xml
+    run nixos.smallContainer nix-instantiate --dry-run "$release" -A closures.smallContainer.x86_64-linux --show-trace
+    run nixos.kde nix-instantiate --dry-run "$release" -A closures.kde.x86_64-linux --show-trace
+    run nixos.lapp nix-instantiate --dry-run "$release" -A closures.lapp.x86_64-linux --show-trace
+    run nix-env.qa nix-env -f "$nixpkgs" -qa
+    run nix-env.qaDrv nix-env -f "$nixpkgs" -qa --drv-path --meta --xml
 
     # It's slightly unclear which of the set to track: qaCount, qaCountDrv, qaCountBroken.
-    num="$(nix-env -f ${nixpkgs} -qa | wc -l)"
+    num="$(nix-env -f "$nixpkgs" -qa | wc -l)"
     echo "nix-env.qaCount $num" >> $out/nix-support/hydra-metrics
-    qaCountDrv="$(nix-env -f ${nixpkgs} -qa --drv-path | wc -l)"
+    qaCountDrv="$(nix-env -f "$nixpkgs" -qa --drv-path | wc -l)"
     num="$((num - $qaCountDrv))"
     echo "nix-env.qaCountBroken $num" >> $out/nix-support/hydra-metrics
 
     # TODO: this has been ignored for some time
     # GC Warning: Bad initial heap size 128k - ignoring it.
     #export GC_INITIAL_HEAP_SIZE=128k
-    run nix-env.qaAggressive nix-env -f ${nixpkgs} -qa
-    run nix-env.qaDrvAggressive nix-env -f ${nixpkgs} -qa --drv-path --meta --xml
+    run nix-env.qaAggressive nix-env -f "$nixpkgs" -qa
+    run nix-env.qaDrvAggressive nix-env -f "$nixpkgs" -qa --drv-path --meta --xml
 
-    lines="$(find ${nixpkgs} -name "*.nix" -type f | xargs cat | wc -l)"
+    lines="$(find "$nixpkgs" -name "*.nix" -type f | xargs cat | wc -l)"
     echo "loc $lines" >> $out/nix-support/hydra-metrics
 
     runHook postInstall
