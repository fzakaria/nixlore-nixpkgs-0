From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] trailbase: fix build due to system libraries
Date: Mon, 09 Nov 2026 09:06:10 +0000
Message-ID: <585320.patch.eec342dfae9b@nixpkgs.nixlore.dev>
In-Reply-To: <585320@nixpkgs.nixlore.dev>
References: <585320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585320/commits/eec342dfae9b2fc623fe3f21e7040ac2a728c3e1
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/tr/trailbase/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/trailbase/package.nix b/pkgs/by-name/tr/trailbase/package.nix
index 34acc80e873b..b918799238cd 100644
--- a/pkgs/by-name/tr/trailbase/package.nix
+++ b/pkgs/by-name/tr/trailbase/package.nix
@@ -3,12 +3,15 @@
   rustPlatform,
   fetchFromGitHub,
   fetchPnpmDeps,
+  aws-lc,
   pkg-config,
   protobuf,
   cmake,
   cacert,
   geos,
   nodejs,
+  sqlite,
+  zstd,
   pnpm_11,
   pnpmConfigHook,
   versionCheckHook,
@@ -23,6 +26,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "trailbase";
   version = "0.32.2";
 
+  strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
@@ -70,7 +74,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     rustPlatform.bindgenHook
   ];
 
-  buildInputs = [ geos ];
+  buildInputs = [
+    aws-lc
+    geos
+    sqlite
+    zstd
+  ];
 
   postPatch = ''
     # `trail --version` prints the git tag. fetchFromGitHub has no .git.
