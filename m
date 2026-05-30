From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libr3: migrate to pcre2 and modernize
Date: Sat, 30 May 2026 22:07:20 +0000
Message-ID: <526145.patch.390fa4c07b19@nixpkgs.nixlore.dev>
In-Reply-To: <526145@nixpkgs.nixlore.dev>
References: <526145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526145/commits/390fa4c07b1986d9a4b028619fbbbaf34bc27901
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link: https://github.com/NixOS/nixpkgs/issues/356387

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/li/libr3/package.nix | 26 +++++++++++++++++---------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/li/libr3/package.nix b/pkgs/by-name/li/libr3/package.nix
index 1145b48362d9..2c4a538103fb 100644
--- a/pkgs/by-name/li/libr3/package.nix
+++ b/pkgs/by-name/li/libr3/package.nix
@@ -2,21 +2,25 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  pcre,
+  pcre2,
   pkg-config,
   check,
   autoreconfHook,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  pname = "r3";
-  version = "1.3.4";
+  pname = "libr3";
+  version = "2.0.0-unstable-2025-11-24";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "c9s";
     repo = "r3";
-    rev = finalAttrs.version;
-    sha256 = "09cixbms817p6nb77wz3rxp0znnac8ybycvsrrzgwlbfn58a3zwl";
+    rev = "b07a1d4dfe02766f104307ec8f00bb74c549bdd4";
+    hash = "sha256-qsnkzciPuBoz2ZJWQUEjieBIY5ix2coFTJaGtDBH6uo=";
   };
 
   nativeBuildInputs = [
@@ -24,15 +28,19 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
 
-  buildInputs = [ check ];
-  propagatedBuildInputs = [ pcre ];
+  buildInputs = [
+    check
+    pcre2
+  ];
 
-  strictDeps = true;
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
 
   meta = {
     description = "High-performance path dispatching library";
     homepage = "https://github.com/c9s/r3";
     license = [ lib.licenses.mit ];
+    pkgConfigModules = [
+      "r3"
+    ];
   };
-
 })
