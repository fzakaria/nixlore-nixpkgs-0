From: "DerGrumpf" <phil.keier@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gs1200-exporter: add updateScript, drop stale postPatch
Date: Wed, 29 Jul 2026 11:25:44 +0000
Message-ID: <547059.patch.fded398a381f@nixpkgs.nixlore.dev>
In-Reply-To: <547059@nixpkgs.nixlore.dev>
References: <547059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547059/commits/fded398a381f170cc6bf713d628d2c58fb6d93dd
X-GitHub-Login: DerGrumpf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Sonnet 5 (Anthropic)
---
 pkgs/by-name/gs/gs1200-exporter/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gs/gs1200-exporter/package.nix b/pkgs/by-name/gs/gs1200-exporter/package.nix
index 25d6bdf1ac7f..4f507964dd38 100644
--- a/pkgs/by-name/gs/gs1200-exporter/package.nix
+++ b/pkgs/by-name/gs/gs1200-exporter/package.nix
@@ -3,24 +3,29 @@
   buildGoModule,
   fetchFromGitHub,
   nixosTests,
+  nix-update-script,
 }:
 buildGoModule rec {
   pname = "gs1200-exporter";
   version = "2.11.13";
   __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "robinelfrink";
     repo = "gs1200-exporter";
     tag = "v${version}";
     hash = "sha256-s+CdJBa9k4DBYBiwEAtWJz1r6DvDQtZR+dEB3FBSu3g=";
   };
+
   vendorHash = "sha256-R8is2TM2npCY1eOTRsL1spTJWf/KiBqHpjr4EjraLeU=";
-  postPatch = ''
-    substituteInPlace go.mod --replace-fail "go 1.26.4" "go 1.26.3"
-  '';
-  passthru.tests = {
-    inherit (nixosTests) gs1200-exporter;
+
+  passthru = {
+    tests = {
+      inherit (nixosTests) gs1200-exporter;
+    };
+    updateScript = nix-update-script { };
   };
+
   meta = {
     description = "Prometheus exporter for Zyxel GS1200 switches";
     homepage = "https://github.com/robinelfrink/gs1200-exporter";
