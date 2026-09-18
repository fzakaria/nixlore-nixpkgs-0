From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] openipmi: improve sim packaging
Date: Fri, 18 Sep 2026 03:44:06 +0000
Message-ID: <564427.patch.e8655a01cafb@nixpkgs.nixlore.dev>
In-Reply-To: <564427@nixpkgs.nixlore.dev>
References: <564427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564427/commits/e8655a01cafb14f3e1bf3bd7013f4c44b5d6d4a0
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
 pkgs/by-name/op/openipmi/package.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/by-name/op/openipmi/package.nix b/pkgs/by-name/op/openipmi/package.nix
index 99bb16107d7e..d403edc65700 100644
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
@@ -19,6 +20,20 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-xi049dp99Cmaw6ZSUI6VlTd1JEAYHjTHayrs69fzAbk=";
   };
 
+  patches = [
+    # Fix broken command order in shipped ipmisim1:
+    (fetchpatch {
+      url = "https://github.com/cminyard/openipmi/commit/07adcedd824496d69be469101a7be1bbe371741a.patch";
+      hash = "sha256-zAbnyliZr5HV9dYlyse4ff1lYJty+/74aqmXHWJM13c=";
+    })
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
@@ -42,6 +57,13 @@ stdenv.mkDerivation (finalAttrs: {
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
