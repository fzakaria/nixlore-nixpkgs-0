From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jigasi: 1.1-311-g3de47d0 -> 1.1-395-g3bb4143
Date: Thu, 06 Nov 2025 23:15:58 +0000
Message-ID: <459300.patch.c27a4a452408@nixpkgs.nixlore.dev>
In-Reply-To: <459300@nixpkgs.nixlore.dev>
References: <459300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459300/commits/c27a4a452408c6afc0b936f2a30fe60ed60b092d
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jigasi/package.nix | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ji/jigasi/package.nix b/pkgs/by-name/ji/jigasi/package.nix
index 0ba3fd32b8a5..7854593db080 100644
--- a/pkgs/by-name/ji/jigasi/package.nix
+++ b/pkgs/by-name/ji/jigasi/package.nix
@@ -9,10 +9,10 @@
 
 let
   pname = "jigasi";
-  version = "1.1-311-g3de47d0";
+  version = "1.1-395-g3bb4143";
   src = fetchurl {
-    url = "https://download.jitsi.org/stable/${pname}_${version}-1_all.deb";
-    hash = "sha256-pwUgkId7AHFjbqYo02fBgm0gsiMqEz+wvwkdy6sgTD0=";
+    url = "https://download.jitsi.org/stable/jigasi_${version}-1_all.deb";
+    hash = "sha256-kBUo9TZZs3/OUrV1t813jk8Pf2vNrKEP7hZL2L2oMNE=";
   };
 in
 stdenv.mkDerivation {
@@ -24,13 +24,13 @@ stdenv.mkDerivation {
 
   installPhase = ''
     runHook preInstall
-    substituteInPlace usr/share/${pname}/${pname}.sh \
-      --replace "exec java" "exec ${jdk11}/bin/java"
+    substituteInPlace usr/share/jigasi/jigasi.sh \
+      --replace-fail "exec java" "exec ${jdk11}/bin/java"
 
     mkdir -p $out/{share,bin}
-    mv usr/share/${pname} $out/share/
+    mv usr/share/jigasi $out/share/
     mv etc $out/
-    ln -s $out/share/${pname}/${pname}.sh $out/bin/${pname}
+    ln -s $out/share/jigasi/jigasi.sh $out/bin/jigasi
     runHook postInstall
   '';
 
@@ -38,15 +38,15 @@ stdenv.mkDerivation {
     single-node-smoke-test = nixosTests.jitsi-meet;
   };
 
-  meta = with lib; {
+  meta = {
     description = "Server-side application that allows regular SIP clients to join Jitsi Meet conferences";
     mainProgram = "jigasi";
     longDescription = ''
       Jitsi Gateway to SIP: a server-side application that allows regular SIP clients to join Jitsi Meet conferences hosted by Jitsi Videobridge.
     '';
     homepage = "https://github.com/jitsi/jigasi";
-    license = licenses.asl20;
-    teams = [ teams.jitsi ];
-    platforms = platforms.linux;
+    license = lib.licenses.asl20;
+    teams = [ lib.teams.jitsi ];
+    platforms = lib.platforms.linux;
   };
 }
