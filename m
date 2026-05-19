From: "kaynetik" <aleksandar@nesovic.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] tfenv: refactor wrapper PATH to let in
Date: Tue, 19 May 2026 09:10:49 +0000
Message-ID: <521878.patch.ee4207062739@nixpkgs.nixlore.dev>
In-Reply-To: <521878@nixpkgs.nixlore.dev>
References: <521878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521878/commits/ee4207062739b6d980ca92d2a020925b743a54a1
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tf/tfenv/package.nix | 27 ++++++++++++++-------------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/tf/tfenv/package.nix b/pkgs/by-name/tf/tfenv/package.nix
index 13293e88a52d..f71b678ee0b3 100644
--- a/pkgs/by-name/tf/tfenv/package.nix
+++ b/pkgs/by-name/tf/tfenv/package.nix
@@ -4,14 +4,24 @@
   fetchFromGitHub,
   makeWrapper,
   nix-update-script,
-  unzip,
+  coreutils,
   curl,
+  gawk,
   gnugrep,
   gnused,
-  gawk,
-  coreutils,
+  unzip,
 }:
 
+let
+  runtimePath = lib.makeBinPath [
+    coreutils
+    curl
+    gawk
+    gnugrep
+    gnused
+    unzip
+  ];
+in
 stdenvNoCC.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
 
@@ -46,16 +56,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     for f in $out/share/tfenv/bin/* $out/share/tfenv/libexec/*; do
       [ -f "$f" ] || continue
       wrapProgram "$f" \
-        --prefix PATH : "${
-          lib.makeBinPath [
-            unzip
-            curl
-            gnugrep
-            gnused
-            gawk
-            coreutils
-          ]
-        }"
+        --prefix PATH : "${runtimePath}"
     done
 
     ln -s $out/share/tfenv/bin/tfenv $out/bin/tfenv
