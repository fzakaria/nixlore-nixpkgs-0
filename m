From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] openipmi: improve sim packaging
Date: Fri, 18 Sep 2026 03:41:34 +0000
Message-ID: <564424.patch.fffe6c03271b@nixpkgs.nixlore.dev>
In-Reply-To: <564424@nixpkgs.nixlore.dev>
References: <564424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564424/commits/fffe6c03271b73a381f72f749fb06fdf525afc4d
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch includes SDR files that are necessary to run the sim. It also
fixes one ordering bug in the command file, as well as a bug in
set_sensor_value command.

These changes unlock the next patch in the series where we utilize the
sim for prometheus ipmi exporter validation.
---
 pkgs/by-name/op/openipmi/package.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/by-name/op/openipmi/package.nix b/pkgs/by-name/op/openipmi/package.nix
index 99bb16107d7e..66360402d0fb 100644
--- a/pkgs/by-name/op/openipmi/package.nix
+++ b/pkgs/by-name/op/openipmi/package.nix
@@ -1,6 +1,7 @@
 {
   stdenv,
   buildPackages,
+  fetchpatch,
   fetchurl,
   popt,
   ncurses,
@@ -19,6 +20,18 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-xi049dp99Cmaw6ZSUI6VlTd1JEAYHjTHayrs69fzAbk=";
   };
 
+  patches = [
+    # Fix broken command order in shipped ipmisim1:
+    # https://github.com/cminyard/openipmi/pull/15
+    ./0001-lanserv-Fix-ipmisim1-FRU-initialization-order.patch
+
+    # Sensors not marked ready after set_sensor_value.
+    (fetchpatch {
+      url = "https://github.com/cminyard/openipmi/commit/2325cc63727bab6a0f29fca2db4ba7d69c11e3b9.patch";
+      hash = "sha256-ZbxV7ThFDbI5vxlLLavMrAZzCj3gPnR0sRcyHub5S30=";
+    })
+  ];
+
   postConfigure = lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     substituteInPlace lanserv/Makefile \
       --replace-fail "sdrcomp/sdrcomp_build -o" "${buildPackages.openipmi}/bin/sdrcomp -o"
@@ -42,6 +55,13 @@ stdenv.mkDerivation (finalAttrs: {
     "BUILD_CC=${stdenv.cc.targetPrefix}cc"
   ];
 
+  # Include SDR files; ipmi-sim requires .bsdr (installed as sdr.20.main) to
+  # advertise its sensor names.
+  postInstall = ''
+    install -Dm444 lanserv/ipmisim1.sdrs $out/share/openipmi/ipmisim1.sdrs
+    install -Dm444 lanserv/ipmisim1.bsdr $out/share/openipmi/ipmisim1.bsdr
+  '';
+
   outputs = [
     "out"
     "lib"
