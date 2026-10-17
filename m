From: "Sirenfal" <avosirenfal@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libpsl: load the public suffix list from /etc at runtime
Date: Sat, 17 Oct 2026 04:45:49 +0000
Message-ID: <575126.patch.ee73865e105d@nixpkgs.nixlore.dev>
In-Reply-To: <575126@nixpkgs.nixlore.dev>
References: <575126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575126/commits/ee73865e105dd5e500f57994e6b3219021f1cb14
X-GitHub-Login: avosirenfal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpsl/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libpsl/package.nix b/pkgs/by-name/li/libpsl/package.nix
index bd488b29599c..508e728b054b 100644
--- a/pkgs/by-name/li/libpsl/package.nix
+++ b/pkgs/by-name/li/libpsl/package.nix
@@ -14,6 +14,8 @@
   pkg-config,
   buildPackages,
   publicsuffix-list,
+  useLatestPSL ? false,
+  pslDistFile ? "/etc/publicsuffix/public_suffix_list.dafsa",
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -58,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  propagatedBuildInputs = [
+  propagatedBuildInputs = lib.optionals useLatestPSL [
     publicsuffix-list
   ];
 
@@ -75,10 +77,16 @@ stdenv.mkDerivation (finalAttrs: {
   configureFlags = [
     # "--enable-gtk-doc"
     "--enable-man"
-    "--with-psl-distfile=${publicsuffix-list}/share/publicsuffix/public_suffix_list.dat"
+    "PYTHON=${lib.getExe buildPackages.python3}"
+  ]
+  # load the latest PSL at runtime so bumping publicsuffix-list doesn't cause mass rebuilds
+  # path may be changed on non-nixos distros, e.g. "/usr/share/publicsuffix/..."
+  ++ lib.optionals (pslDistFile != null) [
+    "--with-psl-distfile=${pslDistFile}"
+  ]
+  ++ lib.optionals useLatestPSL [
     "--with-psl-file=${publicsuffix-list}/share/publicsuffix/public_suffix_list.dat"
     "--with-psl-testfile=${publicsuffix-list}/share/publicsuffix/test_psl.txt"
-    "PYTHON=${lib.getExe buildPackages.python3}"
   ];
 
   enableParallelBuilding = true;
