From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chessx: 1.6.0 -> 1.6.2
Date: Fri, 05 Sep 2025 01:39:05 +0000
Message-ID: <440294.patch.54e706ae993e@nixpkgs.nixlore.dev>
In-Reply-To: <440294@nixpkgs.nixlore.dev>
References: <440294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440294/commits/54e706ae993e19f394ada0150396395662becbf9
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Source: https://sourceforge.net/projects/chessx/files/chessx/1.6.2/

Notes:

- Release 1.6.4 is the latest upstream release but it does not provide
a tgz source archive, so the application cannot be built from source.

- The official code repository (https://github.com/Isarhamster/chessx/)
  does not provide up-to-date release tags.

- Hence, only bump to 1.6.2.

- Previously applied patches have been removed, as they are now included
  in the upstream release.
---
 pkgs/by-name/ch/chessx/package.nix | 31 ++++++++++--------------------
 1 file changed, 10 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/ch/chessx/package.nix b/pkgs/by-name/ch/chessx/package.nix
index 13e77f602379..47d996717eaa 100644
--- a/pkgs/by-name/ch/chessx/package.nix
+++ b/pkgs/by-name/ch/chessx/package.nix
@@ -3,18 +3,17 @@
   lib,
   pkg-config,
   zlib,
-  fetchpatch,
   fetchurl,
   libsForQt5,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "chessx";
-  version = "1.6.0";
+  version = "1.6.2";
 
   src = fetchurl {
     url = "mirror://sourceforge/chessx/chessx-${finalAttrs.version}.tgz";
-    hash = "sha256-76YOe1WpB+vdEoEKGTHeaWJLpCVE4RoyYu1WLy3Dxhg=";
+    hash = "sha256-uwkdhJywLWMJl4/ihMnxqFwnTzUSL+kca5wwiabiD4A=";
   };
 
   nativeBuildInputs = [
@@ -35,30 +34,20 @@ stdenv.mkDerivation (finalAttrs: {
     qttools
   ]);
 
-  patches =
-    # needed to backport patches to successfully build, due to broken release
-    let
-      repo = "https://github.com/Isarhamster/chessx/";
-    in
-    [
-      (fetchpatch {
-        url = "${repo}/commit/9797d46aa28804282bd58ce139b22492ab6881e6.diff";
-        hash = "sha256-RnIf6bixvAvyp1CKuri5LhgYFqhDNiAVYWUmSUDMgVw=";
-      })
-      (fetchpatch {
-        url = "${repo}/commit/4fab4d2f649d1cae2b54464c4e28337d1f20c214.diff";
-        hash = "sha256-EJVHricN+6uabKLfn77t8c7JjO7tMmZGsj7ZyQUGcXA=";
-      })
-    ];
-
   enableParallelBuilding = true;
 
+  # Fails to start on Native Wayland.
+  # See https://sourceforge.net/p/chessx/bugs/299/
+  qtWrapperArgs = [
+    "--set"
+    "QT_QPA_PLATFORM"
+    "xcb"
+  ];
+
   installPhase = ''
     runHook preInstall
-
     install -Dm555 release/chessx -t "$out/bin"
     install -Dm444 unix/chessx.desktop -t "$out/share/applications"
-
     runHook postInstall
   '';
 
