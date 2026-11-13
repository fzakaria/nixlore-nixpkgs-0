From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana: 13.3.0 -> 13.3.1
Date: Fri, 13 Nov 2026 12:09:29 +0000
Message-ID: <587640.patch.7fa6544b27de@nixpkgs.nixlore.dev>
In-Reply-To: <587640@nixpkgs.nixlore.dev>
References: <587640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587640/commits/7fa6544b27de76edd2c7651b6eaaadaeba3afd94
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/grafana/grafana/releases/tag/v13.3.1

Fix: CVE-2026-102589, CVE-2026-107509, CVE-2026-110992, CVE-2026-111024,
     CVE-2026-13721, CVE-2026-14242.
---
 pkgs/by-name/gr/grafana/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gr/grafana/package.nix b/pkgs/by-name/gr/grafana/package.nix
index dcbe326be650..3f90865da009 100644
--- a/pkgs/by-name/gr/grafana/package.nix
+++ b/pkgs/by-name/gr/grafana/package.nix
@@ -28,7 +28,7 @@ let
 in
 buildGo127Module (finalAttrs: {
   pname = "grafana";
-  version = "13.3.0";
+  version = "13.3.1";
 
   subPackages = [
     "pkg/cmd/grafana"
@@ -38,7 +38,7 @@ buildGo127Module (finalAttrs: {
     owner = "grafana";
     repo = "grafana";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-DkeUu2NOdEOx19CggtO0Mgqx+hdRysPvGD73aGeylBI=";
+    hash = "sha256-sv8RHis7EioA2AmaLMfuBfIVuq0P8Hn7det741x+DfY=";
   };
 
   # borrowed from: https://github.com/NixOS/nixpkgs/blob/d70d9425f49f9aba3c49e2c389fe6d42bac8c5b0/pkgs/development/tools/analysis/snyk/default.nix#L20-L22
@@ -54,12 +54,12 @@ buildGo127Module (finalAttrs: {
   # Since this is not a dependency attribute the buildPackages has to be specified.
   offlineCache = buildPackages.yarn-berry_4-fetcher.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes;
-    hash = "sha256-TKxFCDmAB3Sxi/wqw6f6hgHHpVG3ZQemPGz+8A3cgRk=";
+    hash = "sha256-MG3ugZgGmZwlU7ZJzwIhH7c/eJLdkzbR3ZsZllf7/dQ=";
   };
 
   disallowedRequisites = [ finalAttrs.offlineCache ];
 
-  vendorHash = "sha256-VERugA42Tp4Ju8ZIMj7foBk5nlMeE6xCMxQnHkorSW4=";
+  vendorHash = "sha256-LCvahHjznJcC04bT2eyRkpe5z7tIQLGQ+FqUmqjrxJQ=";
 
   # Grafana seems to just set it to the latest version available
   # nowadays.
