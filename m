From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crowdsec: 1.8.1 -> 1.8.2
Date: Sun, 08 Nov 2026 15:35:11 +0000
Message-ID: <584976.patch.085520eff158@nixpkgs.nixlore.dev>
In-Reply-To: <584976@nixpkgs.nixlore.dev>
References: <584976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584976/commits/085520eff158bc0c676f7ea11aab3bb56c088310
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://www.github.com/crowdsecurity/crowdsec/compare/v1.8.1...v1.8.2

Changelog: https://www.github.com/crowdsecurity/crowdsec/releases/tag/v1.8.2
---
 pkgs/by-name/cr/crowdsec/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/cr/crowdsec/package.nix b/pkgs/by-name/cr/crowdsec/package.nix
index f25a59c47cd9..b6dcac36b949 100644
--- a/pkgs/by-name/cr/crowdsec/package.nix
+++ b/pkgs/by-name/cr/crowdsec/package.nix
@@ -1,23 +1,23 @@
 {
   lib,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
   installShellFiles,
   makeBinaryWrapper,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "crowdsec";
-  version = "1.8.1";
+  version = "1.8.2";
 
   src = fetchFromGitHub {
     owner = "crowdsecurity";
     repo = "crowdsec";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gyKqMUnAjfg3eAb7Z27qv6AgSxNo8Z7zIhXTUpkD5i4=";
+    hash = "sha256-KFwsU2JVqdsEUUamjaTg0gCeAIgLwZBxACoMM4624Dg=";
   };
 
-  vendorHash = "sha256-899kCO6wbiNe1NHmtew3ksQXI51LjdlLo5XAplsHUQQ=";
+  vendorHash = "sha256-XAPB2KZAyAv7PGBtMxEbVaRzmDrjc9mwe9lpQV4Cem4=";
 
   nativeBuildInputs = [
     installShellFiles
@@ -72,6 +72,8 @@ buildGoModule (finalAttrs: {
     fi
   '';
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     mainProgram = "crowdsec";
     homepage = "https://crowdsec.net/";
