From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] jigasi: 1.1-395-g3bb4143 -> 1.1-412-ge9a3acc
Date: Fri, 28 Aug 2026 21:18:06 +0000
Message-ID: <557515.patch.a9ac78254eb6@nixpkgs.nixlore.dev>
In-Reply-To: <557515@nixpkgs.nixlore.dev>
References: <557515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557515/commits/a9ac78254eb68c0cd117a02d6aa0df91f20aa1f5
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/jitsi-meet.nix         |  2 ++
 pkgs/by-name/ji/jigasi/package.nix | 17 +++++++----------
 2 files changed, 9 insertions(+), 10 deletions(-)

diff --git a/nixos/tests/jitsi-meet.nix b/nixos/tests/jitsi-meet.nix
index 34b42a3752ed..a4435abeeaaa 100644
--- a/nixos/tests/jitsi-meet.nix
+++ b/nixos/tests/jitsi-meet.nix
@@ -21,6 +21,7 @@
         services.jitsi-meet = {
           enable = true;
           hostName = "server";
+          jigasi.enable = true;
         };
         services.jitsi-videobridge.openFirewall = true;
 
@@ -58,6 +59,7 @@
     ''
       server.wait_for_unit("jitsi-videobridge2.service")
       server.wait_for_unit("jicofo.service")
+      server.wait_for_unit("jigasi.service")
       server.wait_for_unit("nginx.service")
       server.wait_for_unit("prosody.service")
 
diff --git a/pkgs/by-name/ji/jigasi/package.nix b/pkgs/by-name/ji/jigasi/package.nix
index 7854593db080..86f8eadab665 100644
--- a/pkgs/by-name/ji/jigasi/package.nix
+++ b/pkgs/by-name/ji/jigasi/package.nix
@@ -3,20 +3,17 @@
   stdenv,
   fetchurl,
   dpkg,
-  jdk11,
+  jdk17_headless,
   nixosTests,
 }:
 
-let
+stdenv.mkDerivation (finalAttrs: {
   pname = "jigasi";
-  version = "1.1-395-g3bb4143";
+  version = "1.1-412-ge9a3acc";
   src = fetchurl {
-    url = "https://download.jitsi.org/stable/jigasi_${version}-1_all.deb";
-    hash = "sha256-kBUo9TZZs3/OUrV1t813jk8Pf2vNrKEP7hZL2L2oMNE=";
+    url = "https://download.jitsi.org/stable/jigasi_${finalAttrs.version}-1_all.deb";
+    hash = "sha256-NlJxfUyUGUqyk8rQAtykZhyAhMapmTvca42HaG1MRJU=";
   };
-in
-stdenv.mkDerivation {
-  inherit pname version src;
 
   nativeBuildInputs = [ dpkg ];
 
@@ -25,7 +22,7 @@ stdenv.mkDerivation {
   installPhase = ''
     runHook preInstall
     substituteInPlace usr/share/jigasi/jigasi.sh \
-      --replace-fail "exec java" "exec ${jdk11}/bin/java"
+      --replace-fail "exec java" "exec ${lib.getExe jdk17_headless}"
 
     mkdir -p $out/{share,bin}
     mv usr/share/jigasi $out/share/
@@ -49,4 +46,4 @@ stdenv.mkDerivation {
     teams = [ lib.teams.jitsi ];
     platforms = lib.platforms.linux;
   };
-}
+})
