From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform: 1.16.1 -> 1.16.3
Date: Sat, 19 Sep 2026 23:51:02 +0000
Message-ID: <565074.patch.6d66867b2672@nixpkgs.nixlore.dev>
In-Reply-To: <565074@nixpkgs.nixlore.dev>
References: <565074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565074/commits/6d66867b26722f99d2bf03e94b0716965fe7886d
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hashicorp/terraform/compare/v1.16.1...v1.16.3

Changelog: https://github.com/hashicorp/terraform/blob/v1.16.3/CHANGELOG.md
---
 pkgs/by-name/te/terraform/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/te/terraform/package.nix b/pkgs/by-name/te/terraform/package.nix
index 2de4d9c64ab1..de82b4783f6f 100644
--- a/pkgs/by-name/te/terraform/package.nix
+++ b/pkgs/by-name/te/terraform/package.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   lib,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
   makeWrapper,
   coreutils,
@@ -13,18 +13,18 @@
 }:
 
 let
-  package = buildGoModule rec {
+  package = buildGo127Module rec {
     pname = "terraform";
-    version = "1.16.1";
+    version = "1.16.3";
 
     src = fetchFromGitHub {
       owner = "hashicorp";
       repo = "terraform";
       rev = "v${version}";
-      hash = "sha256-0cCEQU+f6wVfcVqFoRA3hpf9Qwdxko2AraeCJQ/vkM4=";
+      hash = "sha256-XfVzSAMx/Y/gqDSXkRtGupGQB0ytBp907zHcsA0IUKw=";
     };
 
-    vendorHash = "sha256-w/dtggDM8sDDA5rqzsRfuZHkBThu6JVvhr13R71E/d8=";
+    vendorHash = "sha256-e3j9PSptoqUV+/CQWLcy3/0E9qhdWbXUe3f+ZB5WsHI=";
 
     patches = [ ./provider-path-0_15.patch ];
 
