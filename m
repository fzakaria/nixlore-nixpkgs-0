From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wgnord: drop resholve.mkDerivation, use makeWrapper
Date: Thu, 30 Apr 2026 21:11:06 +0000
Message-ID: <515189.patch.7d3359871c33@nixpkgs.nixlore.dev>
In-Reply-To: <515189@nixpkgs.nixlore.dev>
References: <515189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515189/commits/7d3359871c3388cc60d4e287bd69db3d49eb2639
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

resholve depends on python27 (EOL); migrating consumers off it unblocks
removing Python 2 from nixpkgs. wgnord is a single-script POSIX shell
program; wrapProgram with PATH covers the runtime input list, and
patchShebangs (auto-run by stdenv's fixupPhase) rewrites the `#!/bin/sh`
shebang to bash from stdenv — same store path makeWrapper uses.

The fake/keep/execer directives have no runtime equivalent and are
dropped. Closure no longer pulls python27 or resholve.

Refs https://github.com/NixOS/nixpkgs/issues/515180
---
 pkgs/by-name/wg/wgnord/package.nix | 46 +++++++++++++++---------------
 1 file changed, 23 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/wg/wgnord/package.nix b/pkgs/by-name/wg/wgnord/package.nix
index 8cfada43b3e5..b58cf57ae632 100644
--- a/pkgs/by-name/wg/wgnord/package.nix
+++ b/pkgs/by-name/wg/wgnord/package.nix
@@ -1,5 +1,4 @@
 {
-  bash,
   coreutils,
   curl,
   fetchFromGitHub,
@@ -8,11 +7,12 @@
   iproute2,
   jq,
   lib,
-  resholve,
+  makeWrapper,
+  stdenvNoCC,
   wireguard-tools,
 }:
 
-resholve.mkDerivation rec {
+stdenvNoCC.mkDerivation rec {
   pname = "wgnord";
   version = "0.2.1";
 
@@ -23,38 +23,38 @@ resholve.mkDerivation rec {
     hash = "sha256-26cfYXtZVQ7kIRxY6oNGCqIjdw/hjwXhVKimVgolLgk=";
   };
 
+  nativeBuildInputs = [ makeWrapper ];
+
   postPatch = ''
     substituteInPlace wgnord \
-      --replace '$conf_dir/countries.txt' "$out/share/countries.txt" \
-      --replace '$conf_dir/countries_iso31662.txt' "$out/share/countries_iso31662.txt"
+      --replace-fail '$conf_dir/countries.txt' "$out/share/countries.txt" \
+      --replace-fail '$conf_dir/countries_iso31662.txt' "$out/share/countries_iso31662.txt"
   '';
 
   dontBuild = true;
 
   installPhase = ''
+    runHook preInstall
     install -Dm 755 wgnord -t $out/bin/
     install -Dm 644 countries.txt -t $out/share/
     install -Dm 644 countries_iso31662.txt -t $out/share/
+    runHook postInstall
   '';
 
-  solutions.default = {
-    scripts = [ "bin/wgnord" ];
-    interpreter = "${bash}/bin/sh";
-    inputs = [
-      coreutils
-      curl
-      gnugrep
-      gnused
-      iproute2
-      jq
-      wireguard-tools
-    ];
-    fix.aliases = true; # curl command in an alias
-    execer = [
-      "cannot:${iproute2}/bin/ip"
-      "cannot:${wireguard-tools}/bin/wg-quick"
-    ];
-  };
+  postFixup = ''
+    wrapProgram $out/bin/wgnord \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          coreutils
+          curl
+          gnugrep
+          gnused
+          iproute2
+          jq
+          wireguard-tools
+        ]
+      }
+  '';
 
   meta = {
     description = "NordVPN Wireguard (NordLynx) client in POSIX shell";
