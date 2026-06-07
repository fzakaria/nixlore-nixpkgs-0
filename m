From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] scanservjs: link nixosTests
Date: Sun, 07 Jun 2026 18:47:04 +0000
Message-ID: <529221.patch.fc05dfe64b4b@nixpkgs.nixlore.dev>
In-Reply-To: <529221@nixpkgs.nixlore.dev>
References: <529221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529221/commits/fc05dfe64b4b0a8496280577ebda5a6322478c15
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scanservjs/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/sc/scanservjs/package.nix b/pkgs/by-name/sc/scanservjs/package.nix
index c386bf6b3dca..311e7aa302d5 100644
--- a/pkgs/by-name/sc/scanservjs/package.nix
+++ b/pkgs/by-name/sc/scanservjs/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   buildNpmPackage,
   nodejs,
+  nixosTests,
 }:
 
 buildNpmPackage (finalAttrs: {
@@ -25,6 +26,10 @@ buildNpmPackage (finalAttrs: {
       --add-flags "'$out/lib/node_modules/scanservjs/app-server/src/server.js'"
   '';
 
+  passthru = {
+    tests.smoke-test = nixosTests.scanservjs;
+  };
+
   meta = {
     description = "SANE scanner nodejs web ui";
     longDescription = "scanservjs is a simple web-based UI for SANE which allows you to share a scanner on a network without the need for drivers or complicated installation.";
