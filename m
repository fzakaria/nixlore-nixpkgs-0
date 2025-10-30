From: =?utf-8?q?Rolf_Schr=C3=B6der?= <rolf.schr@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] novnc: add run time deps to PATH
Date: Thu, 30 Oct 2025 12:42:56 +0000
Message-ID: <456985.patch.7c4014534f0f@nixpkgs.nixlore.dev>
In-Reply-To: <456985@nixpkgs.nixlore.dev>
References: <456985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456985/commits/7c4014534f0fbe0f050d6408d7a79c9355859831
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/novnc/package.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/by-name/no/novnc/package.nix b/pkgs/by-name/no/novnc/package.nix
index 455aba44f34c..8a6acc50071f 100644
--- a/pkgs/by-name/no/novnc/package.nix
+++ b/pkgs/by-name/no/novnc/package.nix
@@ -1,6 +1,11 @@
 {
   lib,
   python3,
+  coreutils-full,
+  gnugrep,
+  hostname,
+  ps,
+  makeWrapper,
   stdenv,
   replaceVars,
   fetchFromGitHub,
@@ -30,10 +35,23 @@ stdenv.mkDerivation rec {
     substituteAllInPlace utils/novnc_proxy
   '';
 
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  runtimeDeps = [
+    coreutils-full
+    gnugrep
+    hostname
+    ps
+  ];
+
   installPhase = ''
     runHook preInstall
 
     install -Dm755 utils/novnc_proxy "$out/bin/novnc"
+    wrapProgram "$out/bin/novnc" --prefix PATH : ${lib.makeBinPath runtimeDeps}
+
     install -dm755 "$out/share/webapps/novnc/"
     cp -a app core po vendor vnc.html karma.conf.js package.json vnc_lite.html "$out/share/webapps/novnc/"
 
