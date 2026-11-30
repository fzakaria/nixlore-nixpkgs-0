From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] utf8cpp: add cmakeConfigModules passthru test
Date: Mon, 30 Nov 2026 07:34:19 +0000
Message-ID: <595443.patch.dcc927baf91d@nixpkgs.nixlore.dev>
In-Reply-To: <595443@nixpkgs.nixlore.dev>
References: <595443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595443/commits/dcc927baf91d22f951c9afad73c62c8af6a977fb
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ut/utf8cpp/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ut/utf8cpp/package.nix b/pkgs/by-name/ut/utf8cpp/package.nix
index 678ab88c92c5..71321b56dd97 100644
--- a/pkgs/by-name/ut/utf8cpp/package.nix
+++ b/pkgs/by-name/ut/utf8cpp/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -26,6 +27,10 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
   __structuredAttrs = true;
 
+  passthru.tests.cmake-config = testers.hasCmakeConfigModules {
+    package = finalAttrs.finalPackage;
+  };
+
   meta = {
     homepage = "https://github.com/nemtrif/utfcpp";
     changelog = "https://github.com/nemtrif/utfcpp/releases/tag/v${finalAttrs.version}";
@@ -36,5 +41,6 @@ stdenv.mkDerivation (finalAttrs: {
       doronbehar
     ];
     platforms = lib.platforms.all;
+    cmakeConfigModules = [ "utf8cpp" ];
   };
 })
