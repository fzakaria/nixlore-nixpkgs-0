From: =?utf-8?q?Kry=C5=A1tof_Baksa?= <git@baksa.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adguardhome: 0.107.80 -> 1.0.0
Date: Sun, 29 Nov 2026 09:35:43 +0000
Message-ID: <594960.patch.ae98ac35ffb4@nixpkgs.nixlore.dev>
In-Reply-To: <594960@nixpkgs.nixlore.dev>
References: <594960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594960/commits/ae98ac35ffb4b89dad60196b42195499564f65b1
X-GitHub-Login: Golbinex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ross Smyth <18294397+RossSmyth@users.noreply.github.com>
---
 pkgs/by-name/ad/adguardhome/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ad/adguardhome/package.nix b/pkgs/by-name/ad/adguardhome/package.nix
index de21bdab04f5..5ef5d9c6b9a3 100644
--- a/pkgs/by-name/ad/adguardhome/package.nix
+++ b/pkgs/by-name/ad/adguardhome/package.nix
@@ -10,23 +10,23 @@
 
 buildGoModule (finalAttrs: {
   pname = "adguardhome";
-  version = "0.107.80";
+  version = "1.0.0";
   src = fetchFromGitHub {
     owner = "AdguardTeam";
     repo = "AdGuardHome";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-B+Li3aeijXFcc+AAXkafinldEluHu1oeUdk919eGkxQ=";
+    hash = "sha256-+pn+0OEk9CR3HdMvxtpAUId2ivzZWTHVuDO6gfCGGOw=";
   };
 
-  vendorHash = "sha256-xQUbRYS1z9WI8x0Uw/QNrITw8Itof6KxRdtnC0DJVkg=";
+  vendorHash = "sha256-J9MjRREeFe3NI9jmECaZ6rqRIRwDx2PfcgirJOPx084=";
 
   dashboard = buildNpmPackage {
     inherit (finalAttrs) src version;
     pname = "adguardhome-dashboard";
     postPatch = ''
-      cd client
+      cd client_v2
     '';
-    npmDepsHash = "sha256-Yyv8dTKhZ9IlIW/x/57cl/+cpvjjycaFLSyOR0IiIPk=";
+    npmDepsHash = "sha256-PV5G1DOOk1Q2dJNfBp9uEeRIFHyUBpf8Un9X8AX9Ro8=";
     npmBuildScript = "build-prod";
     postBuild = ''
       mkdir -p $out/build/
