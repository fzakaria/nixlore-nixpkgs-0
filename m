From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana: 12.3.5 -> 12.3.6
Date: Fri, 27 Mar 2026 10:33:18 +0000
Message-ID: <504014.patch.4136978563c8@nixpkgs.nixlore.dev>
In-Reply-To: <504014@nixpkgs.nixlore.dev>
References: <504014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504014/commits/4136978563c832d3dc50f99caa226c931b366364
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/grafana/grafana/releases/tag/v12.3.6
Announcement: https://grafana.com/blog/grafana-security-release-critical-and-high-severity-security-fixes-for-cve-2026-27876-and-cve-2026-27880/

Fixes CVE-2026-27876, CVE-2026-27877, CVE-2026-28375, CVE-2026-27879
      CVE-2026-27880, CVE-2026-27876

12.4 update: #504009
---
 pkgs/servers/monitoring/grafana/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/monitoring/grafana/default.nix b/pkgs/servers/monitoring/grafana/default.nix
index 57514fdc59e0..a8973c8776fc 100644
--- a/pkgs/servers/monitoring/grafana/default.nix
+++ b/pkgs/servers/monitoring/grafana/default.nix
@@ -21,7 +21,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "grafana";
-  version = "12.3.5";
+  version = "12.3.6";
 
   subPackages = [
     "pkg/cmd/grafana"
@@ -33,7 +33,7 @@ buildGoModule (finalAttrs: {
     owner = "grafana";
     repo = "grafana";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-6g4u+KnixZoHrRNqr2vHFhmHdVV77fLNZzYBvAaabwM=";
+    hash = "sha256-6XkLFTsXnYkCkuGP5DPJPdrCFTBC5eGV5sytHN0wqss=";
   };
 
   # borrowed from: https://github.com/NixOS/nixpkgs/blob/d70d9425f49f9aba3c49e2c389fe6d42bac8c5b0/pkgs/development/tools/analysis/snyk/default.nix#L20-L22
@@ -49,12 +49,12 @@ buildGoModule (finalAttrs: {
   # Since this is not a dependency attribute the buildPackages has to be specified.
   offlineCache = buildPackages.yarn-berry_4-fetcher.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes;
-    hash = "sha256-EtGPaG58D7Xq/V6oSIZPfcUFbQ+p+xfZKgfgt5Elqb4=";
+    hash = "sha256-xRfEeXUlCPO2MUsKeB1XVYJA1n2UXobvU48oh+d53W8=";
   };
 
   disallowedRequisites = [ finalAttrs.offlineCache ];
 
-  vendorHash = "sha256-Uzx3na9n0a8D2wkoWVuBiF+3X7Qx4oSzLfYpOEX3DlM=";
+  vendorHash = "sha256-Q/RhHSGXjMFD/mSyomcemF4rAB+jpNManrNiJfENXt4=";
 
   # Grafana seems to just set it to the latest version available
   # nowadays.
