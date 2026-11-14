From: "Tomasz Fiszer" <tfiszer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] adguardhome: 0.107.79 -> 0.107.80 darwin -> fix by RossSmyth
Date: Sat, 14 Nov 2026 01:43:02 +0000
Message-ID: <587931.patch.f8c5bca979e2@nixpkgs.nixlore.dev>
In-Reply-To: <587931@nixpkgs.nixlore.dev>
References: <587931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587931/commits/f8c5bca979e24d505338f12f55cd4f7711c07e4a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adguardhome/package.nix | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ad/adguardhome/package.nix b/pkgs/by-name/ad/adguardhome/package.nix
index 855fcdfae95c..de21bdab04f5 100644
--- a/pkgs/by-name/ad/adguardhome/package.nix
+++ b/pkgs/by-name/ad/adguardhome/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   buildGoModule,
   buildNpmPackage,
@@ -9,15 +10,15 @@
 
 buildGoModule (finalAttrs: {
   pname = "adguardhome";
-  version = "0.107.79";
+  version = "0.107.80";
   src = fetchFromGitHub {
     owner = "AdguardTeam";
     repo = "AdGuardHome";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2naPxr+ejMKjUz4SWP45XJ6sRd+Ju09+3kjufhRY1Xw=";
+    hash = "sha256-B+Li3aeijXFcc+AAXkafinldEluHu1oeUdk919eGkxQ=";
   };
 
-  vendorHash = "sha256-I0Zqo3s6s8UJ3IJJng32/27WUo/6zPy+jxj98Vh/ja8=";
+  vendorHash = "sha256-xQUbRYS1z9WI8x0Uw/QNrITw8Itof6KxRdtnC0DJVkg=";
 
   dashboard = buildNpmPackage {
     inherit (finalAttrs) src version;
@@ -43,6 +44,19 @@ buildGoModule (finalAttrs: {
     "-X github.com/AdguardTeam/AdGuardHome/internal/version.version=${finalAttrs.version}"
   ];
 
+  __darwinAllowLocalNetworking = true;
+  __structuredAttrs = true;
+  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin (
+    let
+      skippedTests = [
+        "TestDoQServer"
+        "TestWeekly_UnmarshalYAML/bad_time_zone"
+        "TestWeekly_UnmarshalJSON/bad_time_zone"
+      ];
+    in
+    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ]
+  );
+
   passthru = {
     updateScript = ./update.sh;
     schema_version = 34;
