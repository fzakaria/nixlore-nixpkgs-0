From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] openrisk: modernize
Date: Sun, 23 Aug 2026 09:22:00 +0000
Message-ID: <555689.patch.b949a306b2d6@nixpkgs.nixlore.dev>
In-Reply-To: <555689@nixpkgs.nixlore.dev>
References: <555689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555689/commits/b949a306b2d6e1c6a2f460233a7948b891e72b3e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openrisk/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/op/openrisk/package.nix b/pkgs/by-name/op/openrisk/package.nix
index edbeb372b825..1c45a279f9f6 100644
--- a/pkgs/by-name/op/openrisk/package.nix
+++ b/pkgs/by-name/op/openrisk/package.nix
@@ -9,6 +9,8 @@ buildGoModule (finalAttrs: {
   pname = "openrisk";
   version = "0.0.1";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "projectdiscovery";
     repo = "openrisk";
@@ -18,10 +20,7 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-BLowqqlMLDtsthS4uKeycmtG7vASG25CARGpUcuibcw=";
 
-  ldflags = [
-    "-w"
-    "-s"
-  ];
+  ldflags = [ "-s" ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
@@ -30,7 +29,7 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "Tool that generates an AI-based risk score";
     homepage = "https://github.com/projectdiscovery/openrisk";
-    changelog = "https://github.com/projectdiscovery/openrisk/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/projectdiscovery/openrisk/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "openrisk";
