From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] steamcmd: Use stdenvNoCC instead of stdenv
Date: Sun, 29 Mar 2026 17:47:17 +0000
Message-ID: <504765.patch.d6392921e535@nixpkgs.nixlore.dev>
In-Reply-To: <504765@nixpkgs.nixlore.dev>
References: <504765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504765/commits/d6392921e5351120b2ab60c6a55ed0db45c54372
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compiler and linker are not required, so use stdenvNoCC.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/st/steamcmd/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/st/steamcmd/package.nix b/pkgs/by-name/st/steamcmd/package.nix
index 2b64fbd0c596..f0eb5045bf14 100644
--- a/pkgs/by-name/st/steamcmd/package.nix
+++ b/pkgs/by-name/st/steamcmd/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   fetchurl,
   steam-run,
   coreutils,
@@ -24,12 +24,12 @@ let
       };
     };
 in
-stdenv.mkDerivation {
+stdenvNoCC.mkDerivation {
   pname = "steamcmd";
   version = "20180104"; # According to steamcmd_linux.tar.gz mtime
 
   src =
-    srcs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+    srcs.${stdenvNoCC.hostPlatform.system} or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}");
 
   # The source tarball does not have a single top-level directory.
   preUnpack = ''
@@ -49,7 +49,7 @@ stdenv.mkDerivation {
       --subst-var out \
       --subst-var-by coreutils ${coreutils} \
       --subst-var-by steamRoot '${steamRoot}' \
-      --subst-var-by steamRun ${if stdenv.hostPlatform.isLinux then (lib.getExe steam-run) else "exec"}
+      --subst-var-by steamRun ${if stdenvNoCC.hostPlatform.isLinux then (lib.getExe steam-run) else "exec"}
     chmod 0755 $out/bin/steamcmd
   '';
 
