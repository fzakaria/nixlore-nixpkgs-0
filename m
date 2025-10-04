From: "Cobalt" <cobalt@cobalt.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] squid: 7.0.1 -> 7.1
Date: Sat, 04 Oct 2025 23:09:50 +0000
Message-ID: <448675.patch.95fb4946bc1c@nixpkgs.nixlore.dev>
In-Reply-To: <448675@nixpkgs.nixlore.dev>
References: <448675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448675/commits/95fb4946bc1cab9413af0bae83d4b745f0789040
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please refer to
https://github.com/squid-cache/squid/releases/tag/SQUID_7_1 for the full
changelog

(cherry picked from commit e9b46252cadc2b47fa0db3f8c7850c18d0515cdd)
---
 pkgs/by-name/sq/squid/package.nix | 24 +++++++++++-------------
 1 file changed, 11 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/sq/squid/package.nix b/pkgs/by-name/sq/squid/package.nix
index 56bb9d698eb8..7d33a4abff0d 100644
--- a/pkgs/by-name/sq/squid/package.nix
+++ b/pkgs/by-name/sq/squid/package.nix
@@ -17,16 +17,15 @@
   ipv6 ? true,
   nixosTests,
 }:
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "squid";
-  version = "7.0.1";
+  version = "7.1";
 
   src = fetchurl {
     url = "https://github.com/squid-cache/squid/releases/download/SQUID_${
       builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version
     }/squid-${finalAttrs.version}.tar.xz";
-    hash = "sha256-Bw3Y5iGtItRdcAYF6xnSysG2zae3PwTzRXjTw/2N35s=";
+    hash = "sha256-djtaeFYc7cTkdjT6QrjmuNRsh8lJoVG056wjltL5feo=";
   };
 
   nativeBuildInputs = [ pkg-config ];
@@ -81,17 +80,16 @@ stdenv.mkDerivation (finalAttrs: {
     cd test-suite/
   '';
 
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/bin $out/libexec $out/etc $out/share
+  # exit from test-suite/ dir back to src root for correct makefile
+  postCheck = ''
     cd ..
-    cp src/squid $out/bin
-    cp src/unlinkd $out/libexec
-    cp src/mime.conf.default $out/etc/mime.conf
-    cp src/log/file/log_file_daemon $out/libexec
-    cp -r icons $out/share
-    cp -r errors $out/share
-    runHook postInstall
+  '';
+
+  # remove unusual nixos paths (pre-made /var dirs, config grammar) and rename sbin output
+  postInstall = ''
+    rm -r $out/var
+    rm $out/share/mib.txt
+    mv $out/sbin $out/bin
   '';
 
   passthru.tests.squid = nixosTests.squid;
