From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gobuster: 3.8.1 -> 3.8.2
Date: Fri, 12 Sep 2025 19:54:53 +0000
Message-ID: <442461.patch.de007689db9d@nixpkgs.nixlore.dev>
In-Reply-To: <442461@nixpkgs.nixlore.dev>
References: <442461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442461/commits/de007689db9da41427b440ba6b52ac3b1f38828d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/OJ/gobuster/releases/tag/v3.8.2
---
 pkgs/by-name/go/gobuster/package.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/go/gobuster/package.nix b/pkgs/by-name/go/gobuster/package.nix
index e2f22b79cad2..7ffbe56e698e 100644
--- a/pkgs/by-name/go/gobuster/package.nix
+++ b/pkgs/by-name/go/gobuster/package.nix
@@ -1,21 +1,23 @@
 {
   lib,
-  buildGoModule,
+  buildGo125Module,
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGo125Module rec {
   pname = "gobuster";
-  version = "3.8.1";
+  version = "3.8.2";
 
   src = fetchFromGitHub {
     owner = "OJ";
     repo = "gobuster";
     tag = "v${version}";
-    hash = "sha256-ddTu13jbleylrcas93pGL98d0mE+2HNlPCVO+0iCP/4=";
+    hash = "sha256-/woa0w/+aa1S2+Om5EK8I1XEI1mI47vNS1+GDnQHlTA=";
   };
 
-  vendorHash = "sha256-h/ZJeHk0J8qOC/ZWw6gaHwy5mIE7RuZulITbhTpQJi8=";
+  __darwinAllowLocalNetworking = true;
+
+  vendorHash = "sha256-rTN8omPTfSVfp/ythGWxVyq6rR7tJCN2znwMGixiw90=";
 
   ldflags = [
     "-s"
@@ -24,13 +26,13 @@ buildGoModule rec {
 
   meta = {
     description = "Tool used to brute-force URIs, DNS subdomains, Virtual Host names on target web servers";
-    mainProgram = "gobuster";
     homepage = "https://github.com/OJ/gobuster";
-    changelog = "https://github.com/OJ/gobuster/releases/tag/v${version}";
+    changelog = "https://github.com/OJ/gobuster/releases/tag/${src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       fab
       pamplemousse
     ];
+    mainProgram = "gobuster";
   };
 }
