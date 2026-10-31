From: "meztihn" <meztihn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stalonetray: 0.8.5 -> 1.5.0
Date: Sat, 31 Oct 2026 13:18:49 +0000
Message-ID: <581403.patch.edb0f55329f2@nixpkgs.nixlore.dev>
In-Reply-To: <581403@nixpkgs.nixlore.dev>
References: <581403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581403/commits/edb0f55329f20451edb71dea966310ee619412b6
X-GitHub-Login: meztihn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stalonetray/package.nix | 31 ++++++++++++++++++-------
 1 file changed, 22 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/st/stalonetray/package.nix b/pkgs/by-name/st/stalonetray/package.nix
index b21fb057ecb2..fc83660cfcf9 100644
--- a/pkgs/by-name/st/stalonetray/package.nix
+++ b/pkgs/by-name/st/stalonetray/package.nix
@@ -1,44 +1,57 @@
 {
-  autoreconfHook,
+  cmake,
   docbook_xml_dtd_44,
   docbook-xsl-ns,
   fetchFromGitHub,
   lib,
   libx11,
+  libxinerama,
   libxpm,
+  libxrandr,
   libxslt,
+  meson,
+  ninja,
+  pkg-config,
   stdenv,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "stalonetray";
-  version = "0.8.5";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "d3adb5";
     repo = "stalonetray";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-/55oP6xA1LeLawOBkhh9acaDcObO4L4ojcy7e3vwnBw=";
+    rev = finalAttrs.version;
+    sha256 = "sha256-8qf9WFvYdvBnX+Eca8vkAMDYkmEra9B9q+RkRhIXkX4=";
   };
 
   preConfigure =
     let
-      db_root = "${docbook-xsl-ns}/share/xml/docbook-xsl-ns";
-      ac_str = "AC_SUBST(DOCBOOK_ROOT)";
-      ac_str_sub = "DOCBOOK_ROOT=${db_root}; ${ac_str}";
+      docbook_loop = "for root in";
     in
     ''
-      substituteInPlace configure.ac --replace '${ac_str}' '${ac_str_sub}'
+      substituteInPlace generate-manpage.sh --replace '${docbook_loop} \' '${docbook_loop} ${docbook-xsl-ns}/share/xml/docbook-xsl-ns \'
     '';
 
   nativeBuildInputs = [
-    autoreconfHook
+    meson
+    ninja
+    cmake
+    pkg-config
     docbook-xsl-ns
     docbook_xml_dtd_44
+  ];
+  buildInputs = [
     libx11
+    libxinerama
+    libxrandr
     libxpm
     libxslt
   ];
+  mesonFlags = [
+    "-Dtests=disabled"
+  ];
 
   hardeningDisable = [ "format" ];
 
