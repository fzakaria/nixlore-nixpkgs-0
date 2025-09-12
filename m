From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/16] pkgs/top-level/metrics.nix: use json, not XML
Date: Fri, 12 Sep 2025 21:11:05 +0000
Message-ID: <442477.patch.146c6b9aadc7@nixpkgs.nixlore.dev>
In-Reply-To: <442477@nixpkgs.nixlore.dev>
References: <442477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442477/commits/146c6b9aadc712723370be6ecee8d28fc8f60331
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's testing the same thing, and it's useful to have the JSON output.
---
 pkgs/top-level/metrics.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/metrics.nix b/pkgs/top-level/metrics.nix
index 29d66e2c5da8..14ed1092e9ee 100644
--- a/pkgs/top-level/metrics.nix
+++ b/pkgs/top-level/metrics.nix
@@ -86,7 +86,7 @@ stdenvNoCC.mkDerivation {
     run nixos.kde nix-instantiate --option eval-system "$evalSystem" --dry-run "$release" -A closures.kde.x86_64-linux --show-trace
     run nixos.lapp nix-instantiate --option eval-system "$evalSystem" --dry-run "$release" -A closures.lapp.x86_64-linux --show-trace
     run nix-env.qa nix-env --option eval-system "$evalSystem" -f "$nixpkgs" -qa
-    run nix-env.qaDrv nix-env --option eval-system "$evalSystem" -f "$nixpkgs" -qa --drv-path --meta --xml
+    run nix-env.qaDrv nix-env --option eval-system "$evalSystem" -f "$nixpkgs" -qa --drv-path --meta --json
 
     # It's slightly unclear which of the set to track: qaCount, qaCountDrv, qaCountBroken.
     num="$(nix-env --option eval-system "$evalSystem" -f "$nixpkgs" -qa | wc -l)"
@@ -124,7 +124,7 @@ stdenvNoCC.mkDerivation {
 
       | Name | Command |
       |------|---------|
-      | `nix-env.qaDrv` | `nix-env -f ${nixpkgs} -qa --drv-path --meta --xml` |
+      | `nix-env.qaDrv` | `nix-env -f ${nixpkgs} -qa --drv-path --meta --json` |
       | `nix-env.qa` | `nix-env -f ${nixpkgs} -qa` |
       | `nixos.kde` | `nix-instantiate --dry-run ${nixpkgs}/nixos/release.nix -A closures.kde.x86_64-linux --show-trace` |
       | `nixos.lapp` | `nix-instantiate --dry-run ${nixpkgs}/nixos/release.nix -A closures.lapp.x86_64-linux --show-trace` |
