From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] augustus-go: 0.3.0 -> 0.14.34
Date: Sun, 25 Oct 2026 00:06:20 +0000
Message-ID: <578572.patch.69c69e8c07ed@nixpkgs.nixlore.dev>
In-Reply-To: <578572@nixpkgs.nixlore.dev>
References: <578572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578572/commits/69c69e8c07ed37876ad1624ab6d3890414dca3f2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/praetorian-inc/augustus/blob/refs/tags/v0.14.34/CHANGELOG.md
---
 pkgs/by-name/au/augustus-go/package.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/au/augustus-go/package.nix b/pkgs/by-name/au/augustus-go/package.nix
index f1f7a5607e14..204cbad7f76c 100644
--- a/pkgs/by-name/au/augustus-go/package.nix
+++ b/pkgs/by-name/au/augustus-go/package.nix
@@ -1,21 +1,24 @@
 {
   lib,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
+  writableTmpDirAsHomeHook,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "augustus-go";
-  version = "0.3.0";
+  version = "0.14.34";
 
   src = fetchFromGitHub {
     owner = "praetorian-inc";
     repo = "augustus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZQoE8liABfAEceNvtJsHtLyfxECEJIRwK3eKGrMIpIE=";
+    hash = "sha256-UMDyW9fe0SjCYKqpfGdv9DxLhVNEPPyDl9HEV/R50aU=";
   };
 
-  vendorHash = "sha256-IdfrBD0N9zEreUzwMmT84d/UP6KnGETzvwyUfJVpNXo=";
+  vendorHash = "sha256-QjO2nzqmE+P20kRea+mHEHTtt6anRdAo8R4go6Kawfc=";
+
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
   ldflags = [ "-s" ];
 
@@ -26,7 +29,8 @@ buildGoModule (finalAttrs: {
     substituteInPlace internal/detectors/packagehallucination/rubygems_test.go \
       --replace-fail "TestRubyGems_Detect_FakeGem" "Skip_TestRubyGems_Detect_FakeGem"
     # Tests require network access
-    rm  internal/generators/bedrock/bedrock_test.go
+    rm internal/generators/bedrock/bedrock_test.go
+    rm internal/generators/bedrock/nova_test.go
   '';
 
   __darwinAllowLocalNetworking = true;
