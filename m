From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] scanservjs: link nixosTests
Date: Mon, 08 Jun 2026 19:59:06 +0000
Message-ID: <529641.patch.ce12965fd9bc@nixpkgs.nixlore.dev>
In-Reply-To: <529641@nixpkgs.nixlore.dev>
References: <529641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529641/commits/ce12965fd9bcca5d48c66aca77bf0fd2605302a7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit dc0c61e4450744093395789b6ea3192e1e81f341)
---
 pkgs/by-name/sc/scanservjs/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/sc/scanservjs/package.nix b/pkgs/by-name/sc/scanservjs/package.nix
index 3f152503bb81..76a0c39909f1 100644
--- a/pkgs/by-name/sc/scanservjs/package.nix
+++ b/pkgs/by-name/sc/scanservjs/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   buildNpmPackage,
   nodejs,
+  nixosTests,
 }:
 
 buildNpmPackage (finalAttrs: {
@@ -50,6 +51,10 @@ buildNpmPackage (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru = {
+    tests.smoke-test = nixosTests.scanservjs;
+  };
+
   meta = {
     description = "SANE scanner nodejs web ui";
     longDescription = "scanservjs is a simple web-based UI for SANE which allows you to share a scanner on a network without the need for drivers or complicated installation.";
