From: "dfjay" <mail@dfjay.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] eclipse-mat: 1.15.0.20231206 -> 1.17.0.20260601
Date: Sun, 02 Aug 2026 09:22:51 +0000
Message-ID: <548368.patch.d4888490d25a@nixpkgs.nixlore.dev>
In-Reply-To: <548368@nixpkgs.nixlore.dev>
References: <548368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548368/commits/d4888490d25a296480705a8a65a95e2d6cc7a8a0
X-GitHub-Login: dfjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://eclipse.dev/mat/1.17.0/noteworthy.html

Upstream now requires Java 21, so switch to jdk21.

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/ec/eclipse-mat/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ec/eclipse-mat/package.nix b/pkgs/by-name/ec/eclipse-mat/package.nix
index 3f0dfba9ca2a..1dc3c5538f23 100644
--- a/pkgs/by-name/ec/eclipse-mat/package.nix
+++ b/pkgs/by-name/ec/eclipse-mat/package.nix
@@ -5,7 +5,7 @@
   glib,
   gsettings-desktop-schemas,
   gtk3,
-  jdk17,
+  jdk21,
   lib,
   libx11,
   libxrender,
@@ -20,13 +20,13 @@
 }:
 
 let
-  pVersion = "1.15.0.20231206";
+  pVersion = "1.17.0.20260601";
   pVersionTriple = lib.splitVersion pVersion;
   majorVersion = lib.elemAt pVersionTriple 0;
   minorVersion = lib.elemAt pVersionTriple 1;
   patchVersion = lib.elemAt pVersionTriple 2;
   baseVersion = "${majorVersion}.${minorVersion}.${patchVersion}";
-  jdk = jdk17;
+  jdk = jdk21;
 in
 stdenv.mkDerivation rec {
   pname = "eclipse-mat";
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://ftp.halifax.rwth-aachen.de/eclipse//mat/${baseVersion}/rcp/MemoryAnalyzer-${version}-linux.gtk.x86_64.zip";
-    sha256 = "sha256-icmo5zdK0XaH32kXwZUVaQ0VPSGEgvlLr7v7PtdbmCg=";
+    sha256 = "sha256-4eqAp5hNQR5MTX37qwktqSVfe3ctaBolamEEm8yIN2c=";
   };
 
   desktopItem = makeDesktopItem {
@@ -125,7 +125,8 @@ stdenv.mkDerivation rec {
       who is preventing the Garbage Collector from collecting objects,
       run a report to automatically extract leak suspects.
     '';
-    homepage = "https://www.eclipse.org/mat";
+    homepage = "https://eclipse.dev/mat/";
+    changelog = "https://eclipse.dev/mat/${baseVersion}/noteworthy.html";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.epl20;
     maintainers = [ lib.maintainers.ktor ];
