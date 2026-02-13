From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana: 12.3.2 -> 12.3.3, fixes CVE-2026-21722, CVE-2025-41117
Date: Fri, 13 Feb 2026 21:12:37 +0000
Message-ID: <490224.patch.55ec25d3ef87@nixpkgs.nixlore.dev>
In-Reply-To: <490224@nixpkgs.nixlore.dev>
References: <490224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490224/commits/55ec25d3ef8742e51ec37dc3a8a64e69ceab60b4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/grafana/grafana/releases/tag/v12.3.3

Advisories:
* https://grafana.com/security/security-advisories/cve-2025-41117/
* https://grafana.com/security/security-advisories/cve-2026-21722/

(cherry picked from commit e43812ed394c0c693b441969eb695104b053991c)
---
 pkgs/servers/monitoring/grafana/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/monitoring/grafana/default.nix b/pkgs/servers/monitoring/grafana/default.nix
index 43a0cc71034a..98a6e8cfaa00 100644
--- a/pkgs/servers/monitoring/grafana/default.nix
+++ b/pkgs/servers/monitoring/grafana/default.nix
@@ -21,7 +21,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "grafana";
-  version = "12.3.2";
+  version = "12.3.3";
 
   subPackages = [
     "pkg/cmd/grafana"
@@ -33,7 +33,7 @@ buildGoModule (finalAttrs: {
     owner = "grafana";
     repo = "grafana";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-yyToc7jVLqCwZINhya35KGuCRP24TzWouHUm8Yd8e1o=";
+    hash = "sha256-Au4hdVycbu2uCrmtVit/95ixjGwCJCVtqD48PKbWOpQ=";
   };
 
   # borrowed from: https://github.com/NixOS/nixpkgs/blob/d70d9425f49f9aba3c49e2c389fe6d42bac8c5b0/pkgs/development/tools/analysis/snyk/default.nix#L20-L22
@@ -49,12 +49,12 @@ buildGoModule (finalAttrs: {
   # Since this is not a dependency attribute the buildPackages has to be specified.
   offlineCache = buildPackages.yarn-berry_4-fetcher.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes;
-    hash = "sha256-RnYxki15s2crHHBDjpw7vLIMt5fIzM9rWTNjwQlLJ/o=";
+    hash = "sha256-t9Ny0vU9eWOvVkhaC68uzZscUFwH6Ud5+hMFyNF4k5g=";
   };
 
   disallowedRequisites = [ finalAttrs.offlineCache ];
 
-  vendorHash = "sha256-PN5YM0qstHm68ZvBsHBcRVD9NfrJ48EvBJlbwfsyBVY=";
+  vendorHash = "sha256-2IE1v5VnfyMAg/9Vli8WWRUtkkgHrJPE7Heczg5DWbo=";
 
   # Grafana seems to just set it to the latest version available
   # nowadays.
