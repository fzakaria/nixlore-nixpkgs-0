From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] vmTools: update AlmaLinux to 9.7 and 10.1
Date: Wed, 07 Oct 2026 23:44:05 +0000
Message-ID: <571542.patch.fcc7971ed0dd@nixpkgs.nixlore.dev>
In-Reply-To: <571542@nixpkgs.nixlore.dev>
References: <571542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571542/commits/fcc7971ed0dd0257b91450e7bca4e8737a0b9c0a
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/build-support/vm/default.nix | 33 ++++++++++++++++---------------
 1 file changed, 17 insertions(+), 16 deletions(-)

diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index e7ac090bd776..e4096489ccaf 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -1141,22 +1141,23 @@ let
 
     # AlmaLinux's repo.almalinux.org URLs are rolling and change with each minor release.
     # We use vault.almalinux.org instead, which provides stable URLs for specific versions.
+    # The vault only carries x86_64 binaries for a minor release once its successor is out.
     alma9x86_64 = {
-      name = "alma-9.6-x86_64";
-      fullName = "AlmaLinux 9.6 (x86_64)";
+      name = "alma-9.7-x86_64";
+      fullName = "AlmaLinux 9.7 (x86_64)";
       packagesLists = [
         (fetchurl {
-          url = "https://vault.almalinux.org/9.6/BaseOS/x86_64/os/repodata/26d6cf944c86ef850773e61919e892a375ff10bb2254003e1d71673db9900b07-primary.xml.gz";
-          hash = "sha256-JtbPlEyG74UHc+YZGeiSo3X/ELsiVAA+HXFnPbmQCwc=";
+          url = "https://vault.almalinux.org/9.7/BaseOS/x86_64/os/repodata/7bfb61c917da6fd4a47ab918c22a323c430ab063bda0c04440b243794e96d845-primary.xml.gz";
+          hash = "sha256-e/thyRfab9SkerkYwioyPEMKsGO9oMBEQLJDeU6W2EU=";
         })
         (fetchurl {
-          url = "https://vault.almalinux.org/9.6/AppStream/x86_64/os/repodata/afb5d18b78d819d826d3d0e32ba439da7b9e0fd91d726dd833366496b1b8ca20-primary.xml.gz";
-          hash = "sha256-r7XRi3jYGdgm09DjK6Q52nueD9kdcm3YMzZklrG4yiA=";
+          url = "https://vault.almalinux.org/9.7/AppStream/x86_64/os/repodata/e580727c3017b9301a175a0256565c26e800be0bfcdf4402f8cda5682bfa2f36-primary.xml.gz";
+          hash = "sha256-5YByfDAXuTAaF1oCVlZcJugAvgv830QC+M2laCv6LzY=";
         })
       ];
       urlPrefixes = [
-        "https://vault.almalinux.org/9.6/BaseOS/x86_64/os"
-        "https://vault.almalinux.org/9.6/AppStream/x86_64/os"
+        "https://vault.almalinux.org/9.7/BaseOS/x86_64/os"
+        "https://vault.almalinux.org/9.7/AppStream/x86_64/os"
       ];
       archs = [
         "noarch"
@@ -1169,21 +1170,21 @@ let
     };
 
     alma10x86_64 = {
-      name = "alma-10.0-x86_64";
-      fullName = "AlmaLinux 10.0 (x86_64)";
+      name = "alma-10.1-x86_64";
+      fullName = "AlmaLinux 10.1 (x86_64)";
       packagesLists = [
         (fetchurl {
-          url = "https://vault.almalinux.org/10.0/BaseOS/x86_64/os/repodata/4d88695fa7ccb6298897fa9682ac1ded4628df342ffe08312846225e4469e3e4-primary.xml.gz";
-          hash = "sha256-TYhpX6fMtimIl/qWgqwd7UYo3zQv/ggxKEYiXkRp4+Q=";
+          url = "https://vault.almalinux.org/10.1/BaseOS/x86_64/os/repodata/da36967d75a7da5774fb326120e33e1d5c220e7e383f7f8708128bffc993badb-primary.xml.gz";
+          hash = "sha256-2jaWfXWn2ld0+zJhIOM+HVwiDn44P3+HCBKL/8mTuts=";
         })
         (fetchurl {
-          url = "https://vault.almalinux.org/10.0/AppStream/x86_64/os/repodata/11ac32065bae6f2c2451803458690fc550e79f93a4ea9f438930f0c228964791-primary.xml.gz";
-          hash = "sha256-EawyBluubywkUYA0WGkPxVDnn5Ok6p9DiTDwwiiWR5E=";
+          url = "https://vault.almalinux.org/10.1/AppStream/x86_64/os/repodata/70d2517557e43768313013c619c884ba2c0a6d6fcd5eb7611324117563c219dd-primary.xml.gz";
+          hash = "sha256-cNJRdVfkN2gxMBPGGciEuiwKbW/NXrdhEyQRdWPCGd0=";
         })
       ];
       urlPrefixes = [
-        "https://vault.almalinux.org/10.0/BaseOS/x86_64/os"
-        "https://vault.almalinux.org/10.0/AppStream/x86_64/os"
+        "https://vault.almalinux.org/10.1/BaseOS/x86_64/os"
+        "https://vault.almalinux.org/10.1/AppStream/x86_64/os"
       ];
       archs = [
         "noarch"
