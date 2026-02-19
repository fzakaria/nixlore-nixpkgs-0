From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] {,nixos/,tests/}flaresolverr: add diogotcorreia as maintainer
Date: Thu, 19 Feb 2026 08:27:00 +0000
Message-ID: <492011.patch.57d2ae81ab52@nixpkgs.nixlore.dev>
In-Reply-To: <492011@nixpkgs.nixlore.dev>
References: <492011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492011/commits/57d2ae81ab524b8e5a14d5212ddabe80c707703e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 92eded4aeeb1d83764a05314ec58d9440c7663f2)
---
 nixos/modules/services/misc/flaresolverr.nix | 2 ++
 nixos/tests/flaresolverr.nix                 | 2 +-
 pkgs/by-name/fl/flaresolverr/package.nix     | 2 +-
 3 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/flaresolverr.nix b/nixos/modules/services/misc/flaresolverr.nix
index 16313d7de3c6..8aad08abd781 100644
--- a/nixos/modules/services/misc/flaresolverr.nix
+++ b/nixos/modules/services/misc/flaresolverr.nix
@@ -117,4 +117,6 @@ in
 
     networking.firewall = lib.mkIf cfg.openFirewall { allowedTCPPorts = [ cfg.port ]; };
   };
+
+  meta.maintainers = with lib.maintainers; [ diogotcorreia ];
 }
diff --git a/nixos/tests/flaresolverr.nix b/nixos/tests/flaresolverr.nix
index db25ab117cad..19b95565bcb8 100644
--- a/nixos/tests/flaresolverr.nix
+++ b/nixos/tests/flaresolverr.nix
@@ -1,7 +1,7 @@
 { lib, ... }:
 {
   name = "flaresolverr";
-  meta.maintainers = [ ];
+  meta.maintainers = with lib.maintainers; [ diogotcorreia ];
 
   nodes.machine =
     { pkgs, ... }:
diff --git a/pkgs/by-name/fl/flaresolverr/package.nix b/pkgs/by-name/fl/flaresolverr/package.nix
index 58451a6f13aa..7df3aa7be80a 100644
--- a/pkgs/by-name/fl/flaresolverr/package.nix
+++ b/pkgs/by-name/fl/flaresolverr/package.nix
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/FlareSolverr/FlareSolverr/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.mit;
     mainProgram = "flaresolverr";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ diogotcorreia ];
     inherit (undetected-chromedriver.meta) platforms;
   };
 })
