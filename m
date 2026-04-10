From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/22] darwin.file_cmds: migrate to use darwin.sourceRelease
Date: Fri, 10 Apr 2026 00:12:50 +0000
Message-ID: <508474.patch.1fd34d3ed3aa@nixpkgs.nixlore.dev>
In-Reply-To: <508474@nixpkgs.nixlore.dev>
References: <508474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508474/commits/1fd34d3ed3aab86f1a7bb180d5a5a19c2be77232
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/by-name/fi/file_cmds/package.nix   | 20 +++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/darwin/by-name/fi/file_cmds/package.nix b/pkgs/os-specific/darwin/by-name/fi/file_cmds/package.nix
index 160a394b4ba7..1e6433c31098 100644
--- a/pkgs/os-specific/darwin/by-name/fi/file_cmds/package.nix
+++ b/pkgs/os-specific/darwin/by-name/fi/file_cmds/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  apple-sdk,
   bzip2,
   copyfile,
   less,
@@ -11,17 +10,26 @@
   pkg-config,
   removefile,
   shell_cmds,
+  pkgs,
   stdenvNoCC,
   xz,
   zlib,
 }:
 
 let
-  Libc = apple-sdk.sourceRelease "Libc";
-  Libinfo = apple-sdk.sourceRelease "Libinfo";
-  CommonCrypto = apple-sdk.sourceRelease "CommonCrypto";
-  libplatform = apple-sdk.sourceRelease "libplatform";
-  xnu = apple-sdk.sourceRelease "xnu";
+  f =
+    pkgs: prev:
+    if !pkgs.stdenv.hostPlatform.isDarwin || pkgs.stdenv.name == "bootstrap-stage0-stdenv-darwin" then
+      prev.darwin.sourceRelease
+    else
+      f pkgs.stdenv.__bootPackages pkgs;
+  bootstrapSourceRelease = f pkgs pkgs;
+  # TODO(reckenrode): Use `sourceRelease` after migration has been merged and all releases updated to the same version.
+  Libc = bootstrapSourceRelease "Libc";
+  Libinfo = bootstrapSourceRelease "Libinfo";
+  CommonCrypto = bootstrapSourceRelease "CommonCrypto";
+  libplatform = bootstrapSourceRelease "libplatform";
+  xnu = bootstrapSourceRelease "xnu";
 
   privateHeaders = stdenvNoCC.mkDerivation {
     name = "file_cmds-deps-private-headers";
