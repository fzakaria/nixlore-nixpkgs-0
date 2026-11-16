From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libthai: enable structuredAttrs, add testMetaPkgConfig, use hash
Date: Mon, 16 Nov 2026 13:45:28 +0000
Message-ID: <589023.patch.7d119b9c6932@nixpkgs.nixlore.dev>
In-Reply-To: <589023@nixpkgs.nixlore.dev>
References: <589023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589023/commits/7d119b9c6932fba515862f2d170f21f01fa85527
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libthai/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libthai/package.nix b/pkgs/by-name/li/libthai/package.nix
index 367d472090ab..346720d68a5c 100644
--- a/pkgs/by-name/li/libthai/package.nix
+++ b/pkgs/by-name/li/libthai/package.nix
@@ -5,6 +5,7 @@
   installShellFiles,
   pkg-config,
   libdatrie,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -18,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://github.com/tlwg/libthai/releases/download/v${finalAttrs.version}/libthai-${finalAttrs.version}.tar.xz";
-    sha256 = "sha256-3bqLU9/lhMMlN2YDAhioiCVIilGn3u8EHQlucVr2S90=";
+    hash = "sha256-3bqLU9/lhMMlN2YDAhioiCVIilGn3u8EHQlucVr2S90=";
   };
 
   strictDeps = true;
@@ -35,6 +36,10 @@ stdenv.mkDerivation (finalAttrs: {
     installManPage man/man3/*.3
   '';
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://linux.thai.net/projects/libthai/";
     description = "Set of Thai language support routines";
