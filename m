From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] openafs: Remove unneeded /usr/include, /usr/src substitution
Date: Sun, 06 Dec 2026 22:05:23 +0000
Message-ID: <598487.patch.cd4b08c7a794@nixpkgs.nixlore.dev>
In-Reply-To: <598487@nixpkgs.nixlore.dev>
References: <598487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598487/commits/cd4b08c7a794c31e53d68d09c04eb3283b52c001
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
(cherry picked from commit c3016a169900e4bbfdfa26847d10b4cb431b9c1a)
---
 pkgs/by-name/op/openafs/module.nix  | 8 --------
 pkgs/by-name/op/openafs/package.nix | 8 --------
 2 files changed, 16 deletions(-)

diff --git a/pkgs/by-name/op/openafs/module.nix b/pkgs/by-name/op/openafs/module.nix
index 1764e8f2ab24..b64d4688c274 100644
--- a/pkgs/by-name/op/openafs/module.nix
+++ b/pkgs/by-name/op/openafs/module.nix
@@ -8,7 +8,6 @@
   flex,
   bison,
   kernel,
-  glibc,
   perl,
   libtool_2,
   libkrb5,
@@ -50,13 +49,6 @@ stdenv.mkDerivation {
 
   preConfigure = ''
     patchShebangs .
-    for i in `grep -l -R '/usr/\(include\|src\)' .`; do
-      echo "Patch /usr/include and /usr/src in $i"
-      substituteInPlace $i \
-        --replace "/usr/include" "${glibc.dev}/include" \
-        --replace "/usr/src" "${kernelBuildDir}"
-    done
-
     ./regen.sh -q
   '';
 
diff --git a/pkgs/by-name/op/openafs/package.nix b/pkgs/by-name/op/openafs/package.nix
index bcd1f7f86536..d53f14d86925 100644
--- a/pkgs/by-name/op/openafs/package.nix
+++ b/pkgs/by-name/op/openafs/package.nix
@@ -9,7 +9,6 @@
   automake,
   flex,
   bison,
-  glibc,
   perl,
   libkrb5,
   libxslt,
@@ -72,13 +71,6 @@ stdenv.mkDerivation {
 
   preConfigure = ''
     patchShebangs .
-    for i in `grep -l -R '/usr/\(include\|src\)' .`; do
-      echo "Patch /usr/include and /usr/src in $i"
-      substituteInPlace $i \
-        --replace "/usr/include" "${glibc.dev}/include" \
-        --replace "/usr/src" "$TMP"
-    done
-
     for i in ./doc/xml/{AdminGuide,QuickStartUnix,UserGuide}/*.xml; do
       substituteInPlace "''${i}" --replace "http://www.oasis-open.org/docbook/xml/4.3/docbookx.dtd" \
         "${docbook_xml_dtd_43}/xml/dtd/docbook/docbookx.dtd"
