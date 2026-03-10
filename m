From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] calamares: fix wrapper/polkit shenanigans
Date: Tue, 10 Mar 2026 21:03:55 +0000
Message-ID: <498643.patch.2a29261c0241@nixpkgs.nixlore.dev>
In-Reply-To: <498643@nixpkgs.nixlore.dev>
References: <498643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498643/commits/2a29261c0241c32555b17b87ee41047a2c68f8e0
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkexec resolves symlinks now, which makes our job harder. Yay.
---
 pkgs/by-name/ca/calamares-nixos/package.nix | 33 +++++----------------
 pkgs/by-name/ca/calamares/package.nix       |  8 ++---
 2 files changed, 11 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/ca/calamares-nixos/package.nix b/pkgs/by-name/ca/calamares-nixos/package.nix
index bde11446a0e0..b09ace46e8ff 100644
--- a/pkgs/by-name/ca/calamares-nixos/package.nix
+++ b/pkgs/by-name/ca/calamares-nixos/package.nix
@@ -1,30 +1,11 @@
 {
-  lib,
-  runCommand,
-  makeWrapper,
   calamares,
   calamares-nixos-extensions,
 }:
-runCommand "calamares-wrapped"
-  {
-    inherit (calamares) pname version meta;
-
-    nativeBuildInputs = [ makeWrapper ];
-  }
-  ''
-    mkdir -p $out/bin
-
-    cd ${calamares}
-
-    for i in *; do
-      if [ "$i" == "bin" ]; then
-        continue
-      fi
-      ln -s ${calamares}/$i $out/$i
-    done
-
-    makeWrapper ${lib.getExe calamares} $out/bin/calamares \
-      --prefix XDG_DATA_DIRS : ${calamares-nixos-extensions}/share \
-      --prefix XDG_CONFIG_DIRS : ${calamares-nixos-extensions}/etc \
-      --add-flag --xdg-config
-  ''
+calamares.override {
+  extraWrapperArgs = [
+      "--prefix XDG_DATA_DIRS : ${calamares-nixos-extensions}/share"
+      "--prefix XDG_CONFIG_DIRS : ${calamares-nixos-extensions}/etc"
+      "--add-flag --xdg-config"
+  ];
+}
diff --git a/pkgs/by-name/ca/calamares/package.nix b/pkgs/by-name/ca/calamares/package.nix
index 18f4fc3034f0..262f05c4d4a7 100644
--- a/pkgs/by-name/ca/calamares/package.nix
+++ b/pkgs/by-name/ca/calamares/package.nix
@@ -23,6 +23,8 @@
   os-prober,
   xkeyboard_config,
 
+  extraWrapperArgs ? [],
+
   # passthru.tests
   calamares-nixos,
 }:
@@ -84,10 +86,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
-    # this is called via pkexec, which does not resolve symlinks, so the policy
-    # needs to point at the symlinked path
     substituteInPlace io.calamares.calamares.policy \
-      --replace-fail /usr/bin/calamares /run/current-system/sw/bin/calamares
+      --replace-fail /usr/bin/calamares $out/bin/calamares
 
     substituteInPlace src/modules/locale/SetTimezoneJob.cpp src/libcalamares/locale/TimeZone.cpp \
       --replace-fail /usr/share/zoneinfo ${tzdata}/share/zoneinfo
@@ -110,7 +110,7 @@ stdenv.mkDerivation (finalAttrs: {
         xdg-open-nixos
       ]
     }"
-  ];
+  ] ++ extraWrapperArgs;
 
   passthru.tests = {
     inherit calamares-nixos;
