From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snapper: 0.13.1 -> 0.13.2
Date: Mon, 07 Dec 2026 23:42:44 +0000
Message-ID: <599008.patch.5c135a46578c@nixpkgs.nixlore.dev>
In-Reply-To: <599008@nixpkgs.nixlore.dev>
References: <599008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599008/commits/5c135a46578cae3bdf58afd9b65e74a3cfefd42f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 53f0510e2ab99ebf91e53741a9acddf9d25ed48e)
---
 pkgs/by-name/sn/snapper/package.nix | 31 ++++++++++++++++++++---------
 1 file changed, 22 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/sn/snapper/package.nix b/pkgs/by-name/sn/snapper/package.nix
index 15e22b60f550..f42c9ec928d6 100644
--- a/pkgs/by-name/sn/snapper/package.nix
+++ b/pkgs/by-name/sn/snapper/package.nix
@@ -20,20 +20,23 @@
   pam,
   util-linux,
   json_c,
+  jq,
+  makeWrapper,
   nixosTests,
   ncurses,
+  openssl,
   zlib,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "snapper";
-  version = "0.13.1";
+  version = "0.13.2";
 
   src = fetchFromGitHub {
     owner = "openSUSE";
     repo = "snapper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oPIIEReHWkWSj4K/mi1VD3Ukaltquzqh8UVBPc4q+vw=";
+    hash = "sha256-1IeNSWedh3s9ACAKmN5rUhVWorDCE5tGjHZifmBZzUM=";
   };
 
   strictDeps = true;
@@ -44,6 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     docbook_xsl
     libxslt
     docbook_xml_dtd_45
+    makeWrapper
   ];
   buildInputs = [
     acl
@@ -59,6 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     util-linux
     json_c
     ncurses
+    openssl
     zlib
   ];
 
@@ -84,13 +89,21 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall = ''
     rm -r $out/etc/cron.*
     patchShebangs $out/lib/zypp/plugins/commit/*
-    for file in \
-      $out/lib/pam_snapper/* \
-      $out/lib/systemd/system/* \
-      $out/share/dbus-1/system-services/* \
-    ; do
-      substituteInPlace $file --replace-warn "/usr" "$out"
-    done
+    substituteInPlace \
+      "$out"/lib/pam_snapper/*.sh \
+      "$out"/lib/systemd/system/*.service \
+      "$out"/share/dbus-1/system-services/*.service \
+      --replace-fail "/usr" "$out"
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/snapper-sync \
+      --prefix PATH : "$out/bin:${
+        lib.makeBinPath [
+          coreutils
+          jq
+        ]
+      }"
   '';
 
   passthru.tests.snapper = nixosTests.snapper;
