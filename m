From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana: 13.0.12 -> 13.0.13
Date: Fri, 13 Nov 2026 13:12:12 +0000
Message-ID: <587673.patch.e6aaeb5f0baa@nixpkgs.nixlore.dev>
In-Reply-To: <587673@nixpkgs.nixlore.dev>
References: <587673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587673/commits/e6aaeb5f0baac9b035ee042bdb17979ee07c5ae6
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/grafana/grafana/releases/tag/v13.0.13

Fixes CVE-2026-102589, CVE-2026-107365, CVE-2026-107509, CVE-2026-110992,
    CVE-2026-111024, CVE-2026-13721, CVE-2026-14242, CVE-2026-82014
---
 pkgs/by-name/gr/grafana/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gr/grafana/package.nix b/pkgs/by-name/gr/grafana/package.nix
index 8d98fe18a377..9aca8f3e7e20 100644
--- a/pkgs/by-name/gr/grafana/package.nix
+++ b/pkgs/by-name/gr/grafana/package.nix
@@ -21,7 +21,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "grafana";
-  version = "13.0.12";
+  version = "13.0.13";
 
   subPackages = [
     "pkg/cmd/grafana"
@@ -33,7 +33,7 @@ buildGoModule (finalAttrs: {
     owner = "grafana";
     repo = "grafana";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-umpXzGVT+8QZE34X2R/fqWM7sMjdYfw4rFLSkzzHivg=";
+    hash = "sha256-buWU8wxzQdEKAL48X1KIfuElkncKnMLQwbXNjRu9myY=";
   };
 
   patches = [
@@ -55,12 +55,12 @@ buildGoModule (finalAttrs: {
   # Since this is not a dependency attribute the buildPackages has to be specified.
   offlineCache = buildPackages.yarn-berry_4-fetcher.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes patches;
-    hash = "sha256-qrwG1FXSW3DWJWTmZnxVsC+2z6vrFPKQ4BQW6fOlRWQ=";
+    hash = "sha256-D2jlY5poFvLG+oafDomerJzkfnMhY4tu0wYjw8vjVxw=";
   };
 
   disallowedRequisites = [ finalAttrs.offlineCache ];
 
-  vendorHash = "sha256-0eADuuVlNGNJw8embj9aWrMEFCerVXaMYsiJRb13v4g=";
+  vendorHash = "sha256-Aug26G6cuROddjz2Tu2TC87efxnKy0kpwWJChlEJaOA=";
 
   # Grafana seems to just set it to the latest version available
   # nowadays.
