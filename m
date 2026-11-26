From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jack2: enable strictDeps, enable structuredAttrs, use tag/hash
Date: Thu, 26 Nov 2026 11:31:17 +0000
Message-ID: <593580.patch.dde87c663d36@nixpkgs.nixlore.dev>
In-Reply-To: <593580@nixpkgs.nixlore.dev>
References: <593580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593580/commits/dde87c663d365f1a77268a1e2273e3749ba02f0d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jack2/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ja/jack2/package.nix b/pkgs/by-name/ja/jack2/package.nix
index 5f460514b1d7..d6aca5acc1da 100644
--- a/pkgs/by-name/ja/jack2/package.nix
+++ b/pkgs/by-name/ja/jack2/package.nix
@@ -45,8 +45,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "jackaudio";
     repo = "jack2";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-Cslfys5fcZDy0oee9/nM5Bd1+Cg4s/ayXjJJOSQCL4E=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Cslfys5fcZDy0oee9/nM5Bd1+Cg4s/ayXjJJOSQCL4E=";
   };
 
   outputs = [
@@ -75,6 +75,8 @@ stdenv.mkDerivation (finalAttrs: {
     freebsd.libsysinfo
   ];
 
+  strictDeps = true;
+
   patches = [
     (fetchpatch2 {
       # Python 3.12 support
@@ -118,6 +120,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
 
+  __structuredAttrs = true;
+
   meta = {
     description = "JACK audio connection kit, version 2 with jackdbus";
     homepage = "https://jackaudio.org";
