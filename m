From: "Giovanni d'Amelio" <gio@damelio.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] little_boxes: 1.10.0 -> 1.12.1
Date: Fri, 01 May 2026 21:57:03 +0000
Message-ID: <515633.patch.8a22f6e029be@nixpkgs.nixlore.dev>
In-Reply-To: <515633@nixpkgs.nixlore.dev>
References: <515633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515633/commits/8a22f6e029be3c8acf38d05b22c0054bd3d155ba
X-GitHub-Login: giodamelio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also adds nushell shell completions, newly available upstream.

https://github.com/giodamelio/little_boxes/releases/tag/v1.12.1
---
 pkgs/by-name/li/little_boxes/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/little_boxes/package.nix b/pkgs/by-name/li/little_boxes/package.nix
index 35d1aaa1c420..691e964c1846 100644
--- a/pkgs/by-name/li/little_boxes/package.nix
+++ b/pkgs/by-name/li/little_boxes/package.nix
@@ -9,13 +9,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "little_boxes";
-  version = "1.10.0";
+  version = "1.12.1";
 
   src = fetchFromGitHub {
     owner = "giodamelio";
     repo = "little_boxes";
-    rev = finalAttrs.version;
-    hash = "sha256-Quh09K5meiA39ih/orJWF2WfkuZdymxub1dZvns/q3E=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ejFo+BYoXf889G/iLuKITwY3ephkEMS6nLtfi3PozHQ=";
   };
 
   cargoVendorDir = "vendor";
@@ -29,6 +29,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installShellCompletion --bash $extrasPath/little_boxes.bash
     installShellCompletion --fish $extrasPath/little_boxes.fish
     installShellCompletion --zsh $extrasPath/_little_boxes
+    installShellCompletion --nushell $extrasPath/little_boxes.nu
   '';
 
   passthru.tests.version = testers.testVersion {
