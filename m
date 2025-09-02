From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] tpm-tools: 1.3.9.1 -> 1.3.9.2
Date: Tue, 02 Sep 2025 04:51:00 +0000
Message-ID: <439418.patch.7f88c4cf8d00@nixpkgs.nixlore.dev>
In-Reply-To: <439418@nixpkgs.nixlore.dev>
References: <439418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439418/commits/7f88c4cf8d002876c80f99737b3aff1d83f9d1d5
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tp/tpm-tools/package.nix | 27 ++++++++++++++-------------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/tp/tpm-tools/package.nix b/pkgs/by-name/tp/tpm-tools/package.nix
index abfc81a93d59..062e2258a313 100644
--- a/pkgs/by-name/tp/tpm-tools/package.nix
+++ b/pkgs/by-name/tp/tpm-tools/package.nix
@@ -2,34 +2,35 @@
   lib,
   stdenv,
   fetchurl,
+  autoreconfHook,
   trousers,
   openssl,
   opencryptoki,
   perl,
 }:
 
-let
-  version = "1.3.9.1";
-in
 stdenv.mkDerivation rec {
   pname = "tpm-tools";
-  inherit version;
+  version = "1.3.9.2";
 
   src = fetchurl {
-    url = "mirror://sourceforge/trousers/tpm-tools/${version}/${pname}-${version}.tar.gz";
-    sha256 = "0s7srgghykxnlb1g4izabzf2gfb1knxc0nzn6bly49h8cpi19dww";
+    url = "mirror://sourceforge/trousers/tpm-tools/${version}/tpm-tools-${version}.tar.gz";
+    hash = "sha256-ivg3lJouwwsZU4msiisxvEn+MVBQdRt9TQ1DK/eBKpc=";
   };
 
-  sourceRoot = ".";
+  postPatch = ''
+    mkdir -p po
+    mkdir -p m4
+    cp -R po_/* po/
+    touch po/Makefile.in.in
+    touch m4/Makefile.am
+  '';
 
-  patches = [
-    (fetchurl {
-      url = "https://sources.debian.org/data/main/t/tpm-tools/1.3.9.1-0.1/debian/patches/05-openssl1.1_fix_data_mgmt.patch";
-      sha256 = "161yysw4wgy3spsz6p1d0ib0h5pnrqm8bdh1l71c4hz6a6wpcyxj";
-    })
+  nativeBuildInputs = [
+    autoreconfHook
+    perl
   ];
 
-  nativeBuildInputs = [ perl ];
   buildInputs = [
     trousers
     openssl
