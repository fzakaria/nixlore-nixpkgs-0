From: =?utf-8?q?Maximilian_G=C3=BCntner?= <code@mguentner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vacuum-go: build with html-report like upstream binaries
Date: Tue, 29 Sep 2026 14:50:09 +0000
Message-ID: <568295.patch.ddff196a3e56@nixpkgs.nixlore.dev>
In-Reply-To: <568295@nixpkgs.nixlore.dev>
References: <568295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568295/commits/ddff196a3e56ed40b93c8561ae2dd0c1b80750e8
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vacuum-go/package.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/pkgs/by-name/va/vacuum-go/package.nix b/pkgs/by-name/va/vacuum-go/package.nix
index ecb33bd37cc4..65ee8b7449fd 100644
--- a/pkgs/by-name/va/vacuum-go/package.nix
+++ b/pkgs/by-name/va/vacuum-go/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildGoModule,
+  buildNpmPackage,
   fetchFromGitHub,
   testers,
 }:
@@ -25,9 +26,33 @@ buildGoModule (finalAttrs: {
     "-X main.version=v${finalAttrs.version}"
   ];
 
+  tags = [ "html_report_ui" ];
+
+  preBuild = ''
+    mkdir -p html-report/ui/build/static/js
+    cp ${finalAttrs.passthru.htmlReportUI}/static/js/vacuumReport.js html-report/ui/build/static/js/
+    cp ${finalAttrs.passthru.htmlReportUI}/static/js/hydrate.js html-report/ui/build/static/js/
+  '';
+
   subPackages = [ "./vacuum.go" ];
 
   passthru = {
+    # see upstream scripts/build-ui-assets.sh
+    htmlReportUI = buildNpmPackage {
+      pname = "vacuum-html-report-ui";
+      inherit (finalAttrs) version src;
+
+      sourceRoot = "${finalAttrs.src.name}/html-report/ui";
+
+      npmDepsHash = "sha256-DU6kgafGmAi1QTcAbseSl473467YN0E2lXeGYlpUZ68=";
+
+      installPhase = ''
+        runHook preInstall
+        cp -r build "$out"
+        runHook postInstall
+      '';
+    };
+
     tests.version = testers.testVersion {
       package = finalAttrs.finalPackage;
       command = "vacuum version";
