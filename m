From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vuls: build with `GOEXPERIMENT=jsonv2`
Date: Sun, 25 Oct 2026 14:58:41 +0000
Message-ID: <578831.patch.2fcc680f32e2@nixpkgs.nixlore.dev>
In-Reply-To: <578831@nixpkgs.nixlore.dev>
References: <578831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578831/commits/2fcc680f32e2293fc08de58558052f0d002dd750
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_015HBu8nx6hF1s4JaR6hhLHk
---
 pkgs/by-name/vu/vuls/package.nix | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vu/vuls/package.nix b/pkgs/by-name/vu/vuls/package.nix
index bf37cc14bbc9..bf05c87a451c 100644
--- a/pkgs/by-name/vu/vuls/package.nix
+++ b/pkgs/by-name/vu/vuls/package.nix
@@ -1,10 +1,10 @@
 {
   lib,
-  buildGoModule,
+  buildGo126Module,
   fetchFromGitHub,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo126Module (finalAttrs: {
   pname = "vuls";
   version = "0.42.0";
 
@@ -18,6 +18,12 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-1fngQuwYGKGJXValuOfpN6MGBYmc99ljrU4Zhd/xUD8=";
 
+  # The vendored `github.com/aquasecurity/trivy` 0.74 imports `encoding/json/v2`.
+  # Go 1.26 has this package only with `GOEXPERIMENT=jsonv2`, and trivy 0.74
+  # uses its Go 1.26 API. Without it, `buildGoModule` skips `cmd/vuls` and the
+  # other packages that import trivy. Upstream also builds with this setting.
+  env.GOEXPERIMENT = "jsonv2";
+
   ldflags = [
     "-s"
     "-w"
@@ -25,6 +31,14 @@ buildGoModule (finalAttrs: {
     "-X=github.com/future-architect/vuls/config.Revision=${finalAttrs.src.rev}-1970-01-01T00:00:00Z"
   ];
 
+  # `cmd/scanner` imports trivy, thus it builds only with `GOEXPERIMENT`.
+  # Upstream builds it with the `scanner` build tag as `vuls-scanner`.
+  excludedPackages = [ "cmd/scanner" ];
+
+  # The `scanner` package imports trivy, thus its tests run only with
+  # `GOEXPERIMENT`. This test needs network access.
+  checkFlags = [ "-skip=^TestAnalyzeLibrary_PomOnline$" ];
+
   postFixup = ''
     mv $out/bin/cmd $out/bin/trivy-to-vuls
   '';
