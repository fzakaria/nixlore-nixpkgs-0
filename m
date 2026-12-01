From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana: 13.3.1 -> 13.3.2; fix CVE-2026-107561, CVE-2026-88960
Date: Tue, 01 Dec 2026 21:58:00 +0000
Message-ID: <596302.patch.6495af3d8006@nixpkgs.nixlore.dev>
In-Reply-To: <596302@nixpkgs.nixlore.dev>
References: <596302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596302/commits/6495af3d800666f35ffd46797921ead0d8bad509
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/grafana/grafana/releases/tag/v13.3.2
(cherry picked from commit 3e112bd8613519a2320960c9632a97ac47898645)
---
 pkgs/by-name/gr/grafana/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gr/grafana/package.nix b/pkgs/by-name/gr/grafana/package.nix
index c4768c2935bf..0eb7570b06c8 100644
--- a/pkgs/by-name/gr/grafana/package.nix
+++ b/pkgs/by-name/gr/grafana/package.nix
@@ -28,7 +28,7 @@ let
 in
 buildGo127Module (finalAttrs: {
   pname = "grafana";
-  version = "13.3.1";
+  version = "13.3.2";
 
   subPackages = [
     "pkg/cmd/grafana"
@@ -38,7 +38,7 @@ buildGo127Module (finalAttrs: {
     owner = "grafana";
     repo = "grafana";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-sv8RHis7EioA2AmaLMfuBfIVuq0P8Hn7det741x+DfY=";
+    hash = "sha256-v4kVF3ebNHqEjT4C621jvem/DSDeZKpkKbHsRpdWUEE=";
   };
 
   # borrowed from: https://github.com/NixOS/nixpkgs/blob/d70d9425f49f9aba3c49e2c389fe6d42bac8c5b0/pkgs/development/tools/analysis/snyk/default.nix#L20-L22
@@ -58,12 +58,12 @@ buildGo127Module (finalAttrs: {
   # Since this is not a dependency attribute the buildPackages has to be specified.
   offlineCache = buildPackages.yarn-berry_4-fetcher.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes;
-    hash = "sha256-MG3ugZgGmZwlU7ZJzwIhH7c/eJLdkzbR3ZsZllf7/dQ=";
+    hash = "sha256-Z9VZT+GP1UhGW+16T0RSTpQxv4qd8/V+HAQFAVBGy7E=";
   };
 
   disallowedRequisites = [ finalAttrs.offlineCache ];
 
-  vendorHash = "sha256-LCvahHjznJcC04bT2eyRkpe5z7tIQLGQ+FqUmqjrxJQ=";
+  vendorHash = "sha256-jfp8PiQtVloE7LIiNCjkDnp1gh9VKpcNWnyBDlJlRIo=";
 
   # Grafana seems to just set it to the latest version available
   # nowadays.
