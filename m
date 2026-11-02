From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] grafana: 13.0.11 -> 13.0.12; fixes CVE-2026-100105, CVE-2026-88858, CVE-2026-88967
Date: Mon, 02 Nov 2026 13:11:24 +0000
Message-ID: <582228.patch.b0135405f733@nixpkgs.nixlore.dev>
In-Reply-To: <582228@nixpkgs.nixlore.dev>
References: <582228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582228/commits/b0135405f7335dcf061dc6779e242b85b1ca7a04
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/grafana/grafana/releases/tag/v13.0.12
---
 pkgs/by-name/gr/grafana/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gr/grafana/package.nix b/pkgs/by-name/gr/grafana/package.nix
index 74c833800e2e..8d98fe18a377 100644
--- a/pkgs/by-name/gr/grafana/package.nix
+++ b/pkgs/by-name/gr/grafana/package.nix
@@ -21,7 +21,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "grafana";
-  version = "13.0.11";
+  version = "13.0.12";
 
   subPackages = [
     "pkg/cmd/grafana"
@@ -33,7 +33,7 @@ buildGoModule (finalAttrs: {
     owner = "grafana";
     repo = "grafana";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-mPs6kU+SuTDtBzpBqm3od/wRJ1ZlNyPCBBnfH0c9Y0w=";
+    hash = "sha256-umpXzGVT+8QZE34X2R/fqWM7sMjdYfw4rFLSkzzHivg=";
   };
 
   patches = [
@@ -55,12 +55,12 @@ buildGoModule (finalAttrs: {
   # Since this is not a dependency attribute the buildPackages has to be specified.
   offlineCache = buildPackages.yarn-berry_4-fetcher.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes patches;
-    hash = "sha256-e/8klQG1870hvLm8JGX3NLHv5lI9bjPgMss1X8FK1Uc=";
+    hash = "sha256-qrwG1FXSW3DWJWTmZnxVsC+2z6vrFPKQ4BQW6fOlRWQ=";
   };
 
   disallowedRequisites = [ finalAttrs.offlineCache ];
 
-  vendorHash = "sha256-cfA6QMSYDdKhxsi3ovrPmjsodoVd9hZxtwwzNM8QZ9U=";
+  vendorHash = "sha256-0eADuuVlNGNJw8embj9aWrMEFCerVXaMYsiJRb13v4g=";
 
   # Grafana seems to just set it to the latest version available
   # nowadays.
