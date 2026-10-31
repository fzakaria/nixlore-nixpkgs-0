From: "Yifei Sun" <ysun@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nextdns: fix darwin build and add version check
Date: Sat, 31 Oct 2026 12:00:57 +0000
Message-ID: <581384.patch.c482f23905e8@nixpkgs.nixlore.dev>
In-Reply-To: <581384@nixpkgs.nixlore.dev>
References: <581384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581384/commits/c482f23905e8dee4e5dfbc6fc1c536667e993863
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nextdns/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nextdns/package.nix b/pkgs/by-name/ne/nextdns/package.nix
index 13e4ac1d0503..e7ca221fd256 100644
--- a/pkgs/by-name/ne/nextdns/package.nix
+++ b/pkgs/by-name/ne/nextdns/package.nix
@@ -1,13 +1,18 @@
 {
+  lib,
   buildGoModule,
   fetchFromGitHub,
-  lib,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "nextdns";
   version = "1.49.0";
 
+  __structuredAttrs = true;
+
+  __darwinAllowLocalNetworking = true;
+
   src = fetchFromGitHub {
     owner = "nextdns";
     repo = "nextdns";
@@ -19,10 +24,13 @@ buildGoModule (finalAttrs: {
 
   ldflags = [
     "-s"
-    "-w"
     "-X main.version=${finalAttrs.version}"
   ];
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+
   meta = {
     description = "NextDNS DNS/53 to DoH Proxy";
     homepage = "https://nextdns.io";
