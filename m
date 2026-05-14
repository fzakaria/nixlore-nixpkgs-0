From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana: 12.3.6 -> 12.3.6+security-01
Date: Thu, 14 May 2026 15:39:15 +0000
Message-ID: <520127.patch.7c4f3d907c07@nixpkgs.nixlore.dev>
In-Reply-To: <520127@nixpkgs.nixlore.dev>
References: <520127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520127/commits/7c4f3d907c0747c61d07c5fdde915ad8c22c314c
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/grafana/grafana/releases/tag/v12.3.6%2Bsecurity-04

Fixes: CVE-2026-28374, CVE-2026-28376, CVE-2026-28383, CVE-2026-28380, CVE-2026-33376,
       CVE-2026-28379, CVE-2026-33377, CVE-2026-33378, CVE-2026-33381, CVE-2026-33380
---
 pkgs/servers/monitoring/grafana/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/monitoring/grafana/default.nix b/pkgs/servers/monitoring/grafana/default.nix
index a8973c8776fc..6ee483d4da5e 100644
--- a/pkgs/servers/monitoring/grafana/default.nix
+++ b/pkgs/servers/monitoring/grafana/default.nix
@@ -21,7 +21,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "grafana";
-  version = "12.3.6";
+  version = "12.3.6+security-01";
 
   subPackages = [
     "pkg/cmd/grafana"
@@ -33,7 +33,7 @@ buildGoModule (finalAttrs: {
     owner = "grafana";
     repo = "grafana";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-6XkLFTsXnYkCkuGP5DPJPdrCFTBC5eGV5sytHN0wqss=";
+    hash = "sha256-g4oh3jihK4F4Nxbc/wC7JcHc8m1zoopgGKE1pcb/l7c=";
   };
 
   # borrowed from: https://github.com/NixOS/nixpkgs/blob/d70d9425f49f9aba3c49e2c389fe6d42bac8c5b0/pkgs/development/tools/analysis/snyk/default.nix#L20-L22
@@ -49,7 +49,7 @@ buildGoModule (finalAttrs: {
   # Since this is not a dependency attribute the buildPackages has to be specified.
   offlineCache = buildPackages.yarn-berry_4-fetcher.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes;
-    hash = "sha256-xRfEeXUlCPO2MUsKeB1XVYJA1n2UXobvU48oh+d53W8=";
+    hash = "sha256-VhB5bdaJXy9Tbu7jpCMYjU9Y3nc+8b6KqAKvFs5wyZY=";
   };
 
   disallowedRequisites = [ finalAttrs.offlineCache ];
