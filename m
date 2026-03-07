From: "Shiven Garia" <shivengaria@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] olivetin: 2025.11.25 -> 3000.11.1
Date: Sat, 07 Mar 2026 16:53:01 +0000
Message-ID: <497635.patch.8adbf87e4728@nixpkgs.nixlore.dev>
In-Reply-To: <497635@nixpkgs.nixlore.dev>
References: <497635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497635/commits/8adbf87e472896d9d3d38f4ce9b10c93488f5ce0
X-GitHub-Login: Shiven0504
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2026-30233: View permission not being checked when returning dashboards.

Changelog: https://github.com/OliveTin/OliveTin/releases/tag/3000.11.1
Diff: https://github.com/OliveTin/OliveTin/compare/2025.11.25...3000.11.1

Note: Hashes are placeholders and need to be updated on a nix system.
---
 pkgs/by-name/ol/olivetin/package.nix         | 14 ++++--------
 pkgs/by-name/ol/olivetin/update-go-sum.patch | 24 --------------------
 pkgs/by-name/ol/olivetin/update.sh           |  2 +-
 3 files changed, 6 insertions(+), 34 deletions(-)
 delete mode 100644 pkgs/by-name/ol/olivetin/update-go-sum.patch

diff --git a/pkgs/by-name/ol/olivetin/package.nix b/pkgs/by-name/ol/olivetin/package.nix
index 764b66fd36fa..67281974e881 100644
--- a/pkgs/by-name/ol/olivetin/package.nix
+++ b/pkgs/by-name/ol/olivetin/package.nix
@@ -54,14 +54,14 @@ buildGoModule (
       '';
 
       outputHashMode = "recursive";
-      outputHash = "sha256-wHqXsSV18mF/CfLQ0S4rGtT3QRcLnneYXAa8nXZaHpQ=";
+      outputHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
     };
 
     webui = buildNpmPackage {
       pname = "olivetin-webui";
       inherit (finalAttrs) version src;
 
-      npmDepsHash = "sha256-a1BBNlGusdMlmDXgclGqkO8AywSd4DTQKkuBVzuzAfE=";
+      npmDepsHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
 
       sourceRoot = "${finalAttrs.src.name}/webui.dev";
 
@@ -86,20 +86,18 @@ buildGoModule (
 
   {
     pname = "olivetin";
-    version = "2025.11.25";
+    version = "3000.11.1";
 
     src = fetchFromGitHub {
       owner = "OliveTin";
       repo = "OliveTin";
       tag = finalAttrs.version;
-      hash = "sha256-HQLInEVXowWpDaSW/4bduUMdYsvQ0Rju1Rl2l9jupYA=";
+      hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
     };
 
-    patches = [ ./update-go-sum.patch ];
-
     modRoot = "service";
 
-    vendorHash = "sha256-xSroaS6fwHrQ0s09uD3bkBZWWxbIndiOGL2JPvKzC6E=";
+    vendorHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
 
     ldflags = [
       "-s"
@@ -115,8 +113,6 @@ buildGoModule (
       ln -s ${gen} gen
       substituteInPlace internal/config/config.go \
         --replace-fail 'config.WebUIDir = "./webui"' 'config.WebUIDir = "${webui}"'
-      substituteInPlace internal/httpservers/webuiServer_test.go \
-        --replace-fail '"../webui/"' '"${webui}"'
     '';
 
     postInstall = ''
diff --git a/pkgs/by-name/ol/olivetin/update-go-sum.patch b/pkgs/by-name/ol/olivetin/update-go-sum.patch
deleted file mode 100644
index d800f8176d88..000000000000
--- a/pkgs/by-name/ol/olivetin/update-go-sum.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-From 782cb39078967f1ad33dac1518c5a5b0e9f200c9 Mon Sep 17 00:00:00 2001
-From: Defelo <mail@defelo.de>
-Date: Tue, 25 Nov 2025 17:42:18 +0100
-Subject: [PATCH 1/1] update go.sum
-
----
- service/go.sum | 1 +
- 1 file changed, 1 insertion(+)
-
-diff --git a/service/go.sum b/service/go.sum
-index ef8dc72..89b4c1f 100644
---- a/service/go.sum
-+++ b/service/go.sum
-@@ -349,6 +349,7 @@ github.com/stretchr/testify v1.8.0/go.mod h1:yNjHg4UonilssWZ8iaSj1OCr/vHnekPRkoO
- github.com/stretchr/testify v1.8.1/go.mod h1:w2LPCIKwWwSfY2zedu0+kehJoqGctiVI29o6fzry7u4=
- github.com/stretchr/testify v1.10.0 h1:Xv5erBjTwe/5IxqUQTdXv5kgmIvbHo3QQyRwhJsOfJA=
- github.com/stretchr/testify v1.10.0/go.mod h1:r2ic/lqez/lEtzL7wO/rwa5dbSLXVDPFyf8C91i36aY=
-+github.com/stretchr/testify v1.11.1 h1:7s2iGBzp5EwR7/aIZr8ao5+dra3wiQyKjjFuvgVKu7U=
- github.com/stretchr/testify v1.11.1/go.mod h1:wZwfW3scLgRK+23gO65QZefKpKQRnfz6sD981Nm4B6U=
- github.com/subosito/gotenv v1.6.0 h1:9NlTDc1FTs4qu0DDq7AEtTPNw6SVm7uBMsUCUjABIf8=
- github.com/subosito/gotenv v1.6.0/go.mod h1:Dk4QP5c2W3ibzajGcXpNraDfq2IrhjMIvMSWPKKo0FU=
--- 
-2.51.2
-
diff --git a/pkgs/by-name/ol/olivetin/update.sh b/pkgs/by-name/ol/olivetin/update.sh
index 72c12040457f..5750888b6050 100755
--- a/pkgs/by-name/ol/olivetin/update.sh
+++ b/pkgs/by-name/ol/olivetin/update.sh
@@ -3,7 +3,7 @@
 
 set -euo pipefail
 
-nix-update olivetin --src-only --version-regex '^(2\d+\.\d+\.\d+)$'
+nix-update olivetin --src-only --version-regex '^(\d+\.\d+\.\d+)$'
 update-source-version olivetin --source-key=gen --ignore-same-version
 update-source-version olivetin --source-key=webui.npmDeps --ignore-same-version
 update-source-version olivetin --source-key=goModules --ignore-same-version
