From: "Brian McGillion" <bmg.avoin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oculante: Fix broken build
Date: Wed, 08 Oct 2025 09:51:49 +0000
Message-ID: <449840.patch.79dc80a5bc5c@nixpkgs.nixlore.dev>
In-Reply-To: <449840@nixpkgs.nixlore.dev>
References: <449840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449840/commits/79dc80a5bc5c03a8e2cccd2674362c25b4708874
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build break was introduced by the move to Cmake4. However, the offending
package (glsl-to-spriv) has been deprecated and replaced by shaderc. So
use the HEAD of the master branch to pull in this latest version.

A issue has been raised upstream to tag a new official release.

Signed-off-by: Brian McGillion <bmg.avoin@gmail.com>
---
 pkgs/by-name/oc/oculante/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/oc/oculante/package.nix b/pkgs/by-name/oc/oculante/package.nix
index de5883e8d0e1..3341277459ad 100644
--- a/pkgs/by-name/oc/oculante/package.nix
+++ b/pkgs/by-name/oc/oculante/package.nix
@@ -17,21 +17,24 @@
   stdenv,
   gtk3,
   perl,
+  shaderc,
   wrapGAppsHook3,
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "oculante";
-  version = "0.9.2";
+  version = "0.9.2.1-unstable-2025-10-08";
 
   src = fetchFromGitHub {
     owner = "woelper";
     repo = "oculante";
-    rev = version;
-    hash = "sha256-3kDrsD24/TNcA7NkwwCHN4ez1bC5MP7g28H3jaO/M7E=";
+    rev = "51b9f70b35e09850baee85971720b8d3ac49c80b";
+    hash = "sha256-YTrUucO1Fq2TgnV/HHkx2fcHvBupeoMpiBSwqIvyHaQ=";
   };
 
-  cargoHash = "sha256-lksAPT1nuwN5bh3x7+EN4B8ksGtvemt4tbm6/3gqdgE=";
+  cargoHash = "sha256-Bn2HxmFiqOeb3oUnUL/K0SahcFWRlY9RrbGU4orQz+Y=";
+
+  SHADERC_LIB_DIR = "${lib.getLib shaderc}/lib";
 
   nativeBuildInputs = [
     cmake
@@ -44,6 +47,7 @@ rustPlatform.buildRustPackage rec {
   buildInputs = [
     openssl
     fontconfig
+    shaderc
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libGL
